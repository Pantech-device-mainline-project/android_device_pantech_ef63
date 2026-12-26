/*
 * Copyright (C) 2026 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

package org.lineageos.settings.pen;

import android.os.SystemProperties;

import com.android.settingslib.drawer.SwitchController;
import com.android.settingslib.drawer.SwitchesProvider;

import java.util.List;

public class PenModeProvider extends SwitchesProvider {

    @Override
    protected List<SwitchController> createSwitchControllers() {
        return List.of(new PenModeController());
    }

    private static class PenModeController extends SwitchController {
        private static final String CATEGORY_DISPLAY = "com.android.settings.category.ia.display";

        // The touch HAL switches the touch mode by this
        private static final String STYLUS_PROP = "persist.vendor.touch.stylus";

        @Override
        public String getSwitchKey() {
            return "pen_mode";
        }

        @Override
        protected MetaData getMetaData() {
            return new MetaData(CATEGORY_DISPLAY)
                    .setTitle(R.string.pen_mode_title)
                    .setSummary(R.string.pen_mode_summary);
        }

        @Override
        protected boolean isChecked() {
            return SystemProperties.getBoolean(STYLUS_PROP, false);
        }

        @Override
        protected boolean onCheckedChanged(boolean checked) {
            SystemProperties.set(STYLUS_PROP, checked ? "1" : "0");
            return true;
        }

        @Override
        protected String getErrorMessage(boolean attemptedChecked) {
            return null;
        }
    }
}
