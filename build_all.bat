mkdir build
mkdir dist
mkdir dist\lib

call build_zlib.bat v1.2.9 dist\lib
call build_xz.bat v5.2.4 dist\lib
call build_bzip2.bat bzip2-1.0.8 dist\lib
call build_curl.bat curl-7_68_0 dist\lib
call build_sword.bat cc09a6185e17c3cb10de804a65e46e7c15e75473 dist\lib
if errorlevel 1 exit /b 1

xcopy sword\include dist\include /E /I
if errorlevel 1 exit /b 1
