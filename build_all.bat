mkdir build
mkdir dist
mkdir dist\lib

call build_zlib.bat v1.2.9 dist\lib
call build_xz.bat v5.2.4 dist\lib
call build_bzip2.bat bzip2-1.0.8 dist\lib
call build_curl.bat curl-7_68_0 dist\lib
call build_sword.bat c41d2fd103cf56fa9cc277318b776c56c4232041 dist\lib
if errorlevel 1 exit /b 1

xcopy sword\include dist\include /E /I
if errorlevel 1 exit /b 1
