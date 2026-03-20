@echo off

cd /d "%~dp0dart_client" || exit /b

echo GENERATE...
call openapi-generator-cli generate -i http://localhost:8080/v3/api-docs -g dart-dio -o .

echo PUB GET...
call dart pub get

echo BUILD...
call dart run build_runner build

echo DONE