#!/bin/bash

# a2corelte OrangeFox / OFRP 12.1

echo ""
echo "========================================"
echo " A2CORE VENDORSETUP START"
echo "========================================"

export OF_DEFAULT_KEYMASTER_VERSION=3.0
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export LC_ALL=C

# OFRP
export FOX_BUILD_DEVICE=a2corelte
export OF_MAINTAINER=an5403498
export ALLOW_MISSING_DEPENDENCIES=true

# Optional, cek nanti
# export TARGET_ARCH=arm
# export FOX_AB_DEVICE=0

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "SCRIPT_DIR=$SCRIPT_DIR"
echo "FOX_BUILD_DEVICE=$FOX_BUILD_DEVICE"
echo "OF_MAINTAINER=$OF_MAINTAINER"

echo ""
echo "=== CHECK PATCHES DIR ==="
ls -la "$SCRIPT_DIR/patches" || true

echo ""
echo "=== RUN APPLY PATCHES ==="
if [ -f "${SCRIPT_DIR}/patches/apply-patches.sh" ]; then
    bash "${SCRIPT_DIR}/patches/apply-patches.sh"
    PATCH_EXIT=$?
    echo "APPLY PATCH EXIT: $PATCH_EXIT"
else
    echo "!!! apply-patches.sh NOT FOUND !!!"
fi

echo ""
echo "=== EXPORT AGAIN ==="
export FOX_BUILD_DEVICE=a2corelte
export OF_MAINTAINER=an5403498
export ALLOW_MISSING_DEPENDENCIES=true

echo "FINAL FOX_BUILD_DEVICE=$FOX_BUILD_DEVICE"
echo "========================================"
echo " A2CORE VENDORSETUP DONE"
echo "========================================"
echo ""

exit 0

