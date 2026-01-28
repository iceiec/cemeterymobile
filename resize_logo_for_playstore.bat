@echo off
echo Resizing logo for Google Play Store...
echo.

REM Check if ImageMagick is installed
where magick >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ImageMagick not found. Please install ImageMagick first.
    echo Download from: https://imagemagick.org/script/download.php#windows
    echo.
    echo Alternative: Use any image editor to resize assets\images\logo.png to 512x512 pixels
    pause
    exit /b 1
)

REM Create Play Store assets directory
if not exist "play_store_assets" mkdir "play_store_assets"

REM Resize icon to 512x512 for Play Store
echo Resizing icon to 512x512...
magick "assets\images\icon.png" -resize 512x512 "play_store_assets\app_icon_512x512.png"

REM Create feature graphic (1024x500) - you'll need to add text overlay manually
echo Creating feature graphic template...
magick "assets\images\icon.png" -resize 500x500 -background white -gravity center -extent 1024x500 "play_store_assets\feature_graphic_template_1024x500.png"

echo.
echo Assets created in 'play_store_assets' folder:
echo - app_icon_512x512.png (for Play Store)
echo - feature_graphic_template_1024x500.png (add text overlay)
echo.
echo Next steps:
echo 1. Take screenshots of your app running
echo 2. Add text to the feature graphic
echo 3. Upload to Google Play Console
echo.
pause
