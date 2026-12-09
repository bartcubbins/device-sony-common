# Copyright 2014 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Device manifest: What HALs the device provides
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/$(SOMC_KERNEL_VERSION)/manifest.xml
# Framework compatibility matrix: What the device(=vendor) expects of the framework(=system)
DEVICE_MATRIX_FILE   += $(COMMON_PATH)/vintf/compatibility_matrix.xml

# Framework compatibility matrix that contains framework HALs as a vendor extension
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += $(COMMON_PATH)/vintf/$(SOMC_KERNEL_VERSION)/framework_compatibility_matrix.xml

# DSP service
ifeq ($(TARGET_USES_DSP_SERVICE),true)
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/vendor.qti.hardware.dsp.xml
endif

# Radio, single/dual SIM
ifeq ($(PRODUCT_DEVICE_DS),true)
RADIO_VINTF_VARIANT := ds
else
RADIO_VINTF_VARIANT := ss
endif
DEVICE_MANIFEST_FILE += $(sort $(wildcard $(COMMON_PATH)/vintf/$(SOMC_KERNEL_VERSION)/radio/*.xml))
DEVICE_MANIFEST_FILE += $(sort $(wildcard $(COMMON_PATH)/vintf/$(SOMC_KERNEL_VERSION)/radio/$(RADIO_VINTF_VARIANT)/*.xml))

DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/vendor.somc.modem.xml

# Camera
ifneq ($(filter 2.7, $(QTI_CAMERA_PROVIDER_SERVICE)),)
ifeq ($(TARGET_USES_AON_CAMERA),true)
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/vendor.qti.camera.provider@2.7-aon.xml
else
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/vendor.qti.camera.provider@2.7.xml
endif
else
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/vendor.qti.camera.provider-aidl.xml
endif

# Media Codec2
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/venodr.qti.media.c2.xml
DEVICE_MANIFEST_FILE += $(COMMON_PATH)/vintf/venodr.qti.media.c2audio.xml
