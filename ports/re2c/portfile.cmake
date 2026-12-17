set(VCPKG_BUILD_TYPE release)
set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO skvadrik/re2c
    REF 4.1
    SHA512 92546d59b14e79a8cea00e0705feed7a3cd74939c8ab7db100106426c92de7674f8acfe8073d28165d15107bb8df2a20a2286692eda8b9dfd46a314ecfa38a97
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DRE2C_BUILD_TESTS=OFF
        -DRE2C_BUILD_BENCHMARKS=OFF
        -DRE2C_BUILD_LIBS=OFF
        -DRE2C_BUILD_RE2D=OFF
        -DRE2C_BUILD_RE2GO=OFF
        -DRE2C_BUILD_RE2HS=OFF
        -DRE2C_BUILD_RE2JAVA=OFF
        -DRE2C_BUILD_RE2JS=OFF
        -DRE2C_BUILD_RE2OCAML=OFF
        -DRE2C_BUILD_RE2PY=OFF
        -DRE2C_BUILD_RE2RUST=OFF
        -DRE2C_BUILD_RE2V=OFF
        -DRE2C_BUILD_RE2ZIG=OFF
)

vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_copy_tools(TOOL_NAMES re2c AUTO_CLEAN)

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug"
    "${CURRENT_PACKAGES_DIR}/include"
    "${CURRENT_PACKAGES_DIR}/lib"
    "${CURRENT_PACKAGES_DIR}/share/doc"
    "${CURRENT_PACKAGES_DIR}/share/man")

if(EXISTS "${SOURCE_PATH}/LICENSE")
    vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
elseif(EXISTS "${SOURCE_PATH}/LICENSE.txt")
    vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.txt")
endif()
