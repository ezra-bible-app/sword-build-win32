REM *** SWORD ***

git -C sword checkout --detach %1
if errorlevel 1 exit /b 1

mkdir build
del /s /f /q build\sword
mkdir build\sword

set argC=0
for %%x in (%*) do Set /A argC+=1

if %argC% equ 3 (
    set VS=%3
) else (
    set VS=17 2022
)

cmake -B build\sword -G "Visual Studio %VS%" -A Win32 ^
      -DCMAKE_WINDOWS_EXPORT_ALL_SYMBOLS=TRUE ^
      -DZLIB_LIBRARY=%cd%\%2\zlib.lib ^
      -DZLIB_INCLUDE_DIR=%cd%\zlib ^
      -DBZIP2_LIBRARY=%cd%\%2\libbz2.lib ^
      -DBZIP2_INCLUDE_DIR=%cd%\bzip2 ^
      -DXZ_LIBRARY=%cd%\%2\liblzma.lib ^
      -DXZ_INCLUDE_DIR=%cd%\xz\src\liblzma\api ^
      -DCURL_LIBRARY=%cd%\%2\libcurl_imp.lib ^
      -DCURL_INCLUDE_DIR=%cd%\curl\include ^
      -DCMAKE_DISABLE_FIND_PACKAGE_ICU=TRUE ^
      -DCMAKE_BUILD_TYPE=Release ^
      sword
if errorlevel 1 exit /b 1

devenv build\sword\libsword.sln /Build Release /Project sword
if errorlevel 1 exit /b 1
dir build\sword\Release\
copy build\sword\Release\sword.dll %2\
if errorlevel 1 exit /b 1
copy build\sword\Release\sword.lib %2\
if errorlevel 1 exit /b 1
