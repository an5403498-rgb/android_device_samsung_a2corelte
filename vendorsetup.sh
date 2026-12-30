#!/bin/bash

# a2corelte OrangeFox
export OF_DEFAULT_KEYMASTER_VERSION=3.0
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export LC_ALL=C

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -f "${SCRIPT_DIR}/patches/apply-patches.sh" ]; then
    bash "${SCRIPT_DIR}/patches/apply-patches.sh"
fi
