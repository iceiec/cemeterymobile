@echo off
echo Creating release keystore for Play Store deployment...
echo.

"C:\Program Files\Java\jre-1.8\bin\keytool.exe" -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload -storepass tombnav123 -keypass tombnav123 -dname "CN=TombNav Mobile, OU=Development, O=TombNav, L=City, S=State, C=US"

echo.
echo Keystore created successfully!
echo File: upload-keystore.jks
echo Alias: upload
echo Store Password: tombnav123
echo Key Password: tombnav123
echo.
echo IMPORTANT: Keep these passwords safe! You'll need them for future updates.
pause

