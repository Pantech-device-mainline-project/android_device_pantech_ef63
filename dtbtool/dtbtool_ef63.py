#!/usr/bin/env python3
#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
"""Pack the EF63 DTB as a QCDT version 2 dt.img.

Called by vendor/lineage/build/tasks/dt_image.mk as
  dtbtool_ef63 [BOARD_DTBTOOL_ARGS] -o <out> -s <page size> -p <dtc dir> <dir>
It packs one entry per qcom,msm-id x qcom,board-id pair of the DTB, as the
aboot matches them, all pointing at the same DTB.
"""

import argparse
import os
import struct
import sys

DTB_NAME = "qcom-msm8974pro-pantech-ef63.dtb"


def fdt_props(blob, wanted):
    """Return the root node properties named in wanted, as raw bytes."""
    magic, _, off_struct, off_strings = struct.unpack_from(">IIII", blob, 0)
    if magic != 0xD00DFEED:
        raise ValueError("not a DTB")
    pos, depth, found = off_struct, 0, {}
    while True:
        (tag,) = struct.unpack_from(">I", blob, pos)
        pos += 4
        if tag == 1:  # FDT_BEGIN_NODE
            end = blob.index(b"\0", pos)
            pos = (end + 4) & ~3
            depth += 1
        elif tag == 2:  # FDT_END_NODE
            depth -= 1
            if depth == 0:
                break
        elif tag == 3:  # FDT_PROP
            length, nameoff = struct.unpack_from(">II", blob, pos)
            pos += 8
            name_end = blob.index(b"\0", off_strings + nameoff)
            name = blob[off_strings + nameoff:name_end].decode()
            if depth == 1 and name in wanted:
                found[name] = blob[pos:pos + length]
            pos = (pos + length + 3) & ~3
        elif tag == 4:  # FDT_NOP
            continue
        elif tag == 9:  # FDT_END
            break
    return found


def cells(raw, n):
    vals = struct.unpack(">%dI" % (len(raw) // 4), raw)
    return [vals[i:i + n] for i in range(0, len(vals), n)]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("-o", dest="out", required=True)
    parser.add_argument("-s", dest="page_size", type=int, default=2048)
    parser.add_argument("-p", dest="dtc_path")
    parser.add_argument("-2", dest="v2", action="store_true")
    parser.add_argument("dir")
    args = parser.parse_args()

    path = None
    for root, _, files in os.walk(args.dir):
        if DTB_NAME in files:
            path = os.path.join(root, DTB_NAME)
            break
    if path is None:
        sys.exit("dtbtool_ef63: no %s under %s" % (DTB_NAME, args.dir))

    with open(path, "rb") as f:
        dtb = f.read()
    props = fdt_props(dtb, ("qcom,msm-id", "qcom,board-id"))
    msm_ids = cells(props["qcom,msm-id"], 2)
    board_ids = cells(props["qcom,board-id"], 2)
    entries = [(m, b) for m in msm_ids for b in board_ids]

    page = args.page_size
    header = 12 + len(entries) * 24 + 4
    dtb_off = (header + page - 1) // page * page
    dtb_size = (len(dtb) + page - 1) // page * page

    table = b"QCDT" + struct.pack("<II", 2, len(entries))
    for (msm, rev), (board, subtype) in entries:
        table += struct.pack("<6I", msm, board, subtype, rev, dtb_off, dtb_size)
    table += struct.pack("<I", 0)

    with open(args.out, "wb") as f:
        f.write(table.ljust(dtb_off, b"\0"))
        f.write(dtb.ljust(dtb_size, b"\0"))


if __name__ == "__main__":
    main()
