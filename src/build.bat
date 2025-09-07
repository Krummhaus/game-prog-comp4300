@echo off
REM Setup the VS build environment (x64)
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" amd64

REM === SFML Configuration ===
REM Hardcoded path to your SFML installation
set SFML_DIR=C:\libraries\SFML-2.6.2
set SFML_LIBS_DIR=%SFML_DIR%\lib
set SFML_INCLUDE_DIR=%SFML_DIR%\include

REM === ImGui Configuration ===
REM Hardcoded path to your ImGui installation.
set IMGUI_DIR=C:\libraries\imgui
set IMGUI_BACKENDS_DIR=%IMGUI_DIR%\backends
set IMGUI_SFML_DIR=C:\libraries\imgui-sfml-2.6.x

REM === Source Files ===
REM List all source files to be compiled
set SOURCE_FILES=..\src\Main.cpp 
    REM "%IMGUI_DIR%\imgui.cpp" ^
    REM "%IMGUI_DIR%\imgui_draw.cpp" ^
    REM "%IMGUI_DIR%\imgui_widgets.cpp" ^
    REM "%IMGUI_DIR%\imgui_tables.cpp" ^
    REM "%IMGUI_DIR%\imgui_demo.cpp" ^
    REM "%IMGUI_SFML_DIR%\imgui-SFML.cpp"

REM === Compiler and Linker Flags ===
REM /I -> Add include directories for header files
REM /D -> Define preprocessor macros. SFML_STATIC is required for static linking.
set INCLUDE_FLAGS=/I"%SFML_INCLUDE_DIR%" /I"%IMGUI_DIR%" /I"%IMGUI_BACKENDS_DIR%" /I"%IMGUI_SFML_DIR%" /D SFML_STATIC

REM /link -> Pass options to the linker
REM /LIBPATH -> Add library directories for .lib files
REM set LINKER_FLAGS=/link /LIBPATH:"%SFML_LIBS_DIR%" /SUBSYSTEM:CONSOLE ^
    REM ws2_32.lib ^
    REM advapi32.lib ^
    REM user32.lib ^
    REM gdi32.lib ^
    REM winmm.lib ^
    REM opengl32.lib ^
    REM freetype.lib ^
    REM sfml-audio-s-d.lib ^
    REM sfml-graphics-s-d.lib ^
    REM sfml-window-s-d.lib ^
    REM sfml-system-s-d.lib

REM Check if the build directory exists, if not, create it
if not exist ..\build_win32\ mkdir ..\build_win32\

REM Change directory to 'build_win32' to store all output files
pushd ..\build_win32\

REM Run the MSVC compiler (cl.exe)
cl /EHsc /std:c++17 -Zi %INCLUDE_FLAGS% %SOURCE_FILES% %LINKER_FLAGS%
IF %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ Build failed!
    echo.
    popd
    exit /b %ERRORLEVEL%
)

echo.
echo ✅ Build successful!
echo.

REM Return to the original directory
popd
