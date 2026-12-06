#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2025 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#

 AERA_MAINTAINER := CHANGE_ME
 AERA_SCREEN_H := 2400
 AERA_STATUS_H := 100
 AERA_HIDE_NOTCH := 1
 AERA_STATUS_INDENT_LEFT := 48
 AERA_STATUS_INDENT_RIGHT := 48

 AERA_ENABLE_ALL_PARTITION_TOOLS := 1
 AERA_WORKAROUND_BACKUP_BUG := 1
 AERA_FORCE_DATA_FORMAT_F2FS := 1
 AERA_UNBIND_SDCARD_F2FS := 1
 AERA_WIPE_METADATA_AFTER_DATAFORMAT := 1
 AERA_DYNAMIC_FULL_SIZE := 9126805504
 AERA_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO := 1
 AERA_NO_TREBLE_COMPATIBILITY_CHECK := 1
 AERA_USE_LZ4_COMPRESSION := 1

# --- Ported 1:1 from the OrangeFox spes tree (OF_/FOX_ -> AERA_) ---------------
# These names follow the prefix rule seen in the infiniti tree. They are NOT
# verified against AERA's bootable/recovery: delete any line the stack ignores.
 AERA_CLOCK_POS := 1
 AERA_ALLOW_DISABLE_NAVBAR := 0
 AERA_SPLASH_MAX_SIZE := 130
 AERA_ADVANCED_SECURITY := 1
 AERA_NO_MIUI_PATCH_WARNING := 1
 AERA_DONT_PATCH_ENCRYPTED_DEVICE := 1
 AERA_USE_MAGISKBOOT_FOR_ALL_PATCHES := 1
 AERA_QUICK_BACKUP_LIST := "/boot;/data;"
 AERA_RECOVERY_SYSTEM_PARTITION := "/dev/block/mapper/system"
 AERA_RECOVERY_VENDOR_PARTITION := "/dev/block/mapper/vendor"
 AERA_BUGGED_AOSP_ARB_WORKAROUND := "1616300800"
#
