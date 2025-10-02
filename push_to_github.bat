@echo off
echo ===========================================
echo  AUTOMATIC GITHUB PUSH SCRIPT
echo ===========================================
echo.

echo Step 1: Checking git status...
git status
echo.

echo Step 2: Adding all files to staging...
git add .
echo ✓ All files added to staging
echo.

echo Step 3: Committing changes...
git commit -m "Complete Flutter Real Estate App - All features included: About Screen with CEO profile, Home Screen, Property Details, Search, Favorites, Login/Register, Settings, Profile, Booking system, Animations, Professional UI design, and comprehensive functionality"
echo ✓ Changes committed
echo.

echo Step 4: Checking current branch...
git branch
echo.

echo Step 5: Attempting to push to main branch...
git push -u origin main
if %errorlevel% neq 0 (
    echo.
    echo ❌ Push to main failed, trying master branch...
    git push -u origin master
    if %errorlevel% neq 0 (
        echo.
        echo ❌ Push to master also failed, trying to set upstream...
        git branch -M main
        git push -u origin main
        if %errorlevel% neq 0 (
            echo.
            echo ❌ All attempts failed. You may need to:
            echo 1. Check your internet connection
            echo 2. Verify your GitHub credentials
            echo 3. Use Personal Access Token instead of password
            echo.
            pause
            exit /b 1
        )
    )
)

echo.
echo ✅ SUCCESS! Your code has been pushed to GitHub!
echo 🌐 Repository: https://github.com/sannikumar85/Mobile_app_of_real_state
echo.
echo Press any key to exit...
pause > nul