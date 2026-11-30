#!/bin/bash

export HDF5PLUGIN_HDF5_DIR=${PREFIX}

if [[ "${target_platform}" == osx-* ]]; then
    export CFLAGS="${CFLAGS} -Wno-error=incompatible-pointer-types"
fi

$PYTHON -m pip install . --no-deps --ignore-installed -vv
