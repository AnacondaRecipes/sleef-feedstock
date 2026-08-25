mkdir build
cd build

set SLEEF_EXTRA_ARGS=
if "%target_platform%"=="win-arm64" set SLEEF_EXTRA_ARGS=-DSLEEF_ARCH_AARCH64=ON

cmake ^
    -G "Ninja" ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DSLEEF_BUILD_TESTS=OFF ^
    -DSLEEF_BUILD_SHARED_LIBS=ON ^
    -DSLEEF_BUILD_SCALAR_LIB=ON ^
    %SLEEF_EXTRA_ARGS% ^
    -DSLEEF_BUILD_QUAD=ON ^
    -DSLEEF_BUILD_GNUABI_LIBS=ON ^
    -DSLEEF_ENABLE_TLFLOAT=OFF ^
    -DCMAKE_PREFIX_PATH=%LIBRARY_PREFIX% ^
    -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
    -DCMAKE_INSTALL_LIBDIR=lib ^
    ..

cmake --build . --target install --config Release
