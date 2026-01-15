@echo off
echo ==========================================
echo Git Setup and Push Script
echo ==========================================

echo We need to set your Git identity for this repository.
set /p GitEmail="Enter your email for Git (e.g., your@email.com): "
set /p GitName="Enter your name for Git: "

echo.
echo Setting configuration...
git config user.email "%GitEmail%"
git config user.name "%GitName%"

echo.
echo Adding all files...
git add .

echo.
echo Committing changes...
git commit -m "Add netlify.toml and prepare for deployment"

echo.
echo Configuring branch and remote...
:: Ensure the branch is named 'main'
git branch -M main

:: Add remote, ignore error if it already exists
git remote add origin https://github.com/hermits-diner/classroom_toolkit.git 2>NUL
:: Ensure correct URL
git remote set-url origin https://github.com/hermits-diner/classroom_toolkit.git

echo.
echo Pushing to GitHub...
git push -u origin main

echo.
echo Done!
pause
