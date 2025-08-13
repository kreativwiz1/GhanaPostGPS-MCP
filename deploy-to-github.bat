@echo off
echo Ghana Post MCP Server - GitHub Deployment Script
echo.

echo Step 1: Initializing Git repository...
git init

echo.
echo Step 2: Adding all files...
git add .

echo.
echo Step 3: Creating initial commit...
git commit -m "Initial commit: Ghana Post MCP Server

Features:
- Complete MCP server implementation with 4 tools
- GPS address lookup with real Ghana Post API integration
- Address validation and format checking
- Batch processing for multiple GPS codes
- Coordinate generation for nearby locations
- TypeScript implementation with comprehensive error handling
- Ready for Claude Desktop integration
- Automated setup and testing scripts

Tools available:
1. lookup_gps_address - Convert GPS codes to location details
2. validate_gps_code - Validate GPS code format
3. batch_lookup_gps - Process multiple GPS codes at once
4. find_nearby_coordinates - Generate nearby coordinates

Usage:
- Build: npm run build
- Test: npm run test
- Configure Claude Desktop: .\configure-claude.bat"

echo.
echo Step 4: Setting main branch...
git branch -M main

echo.
echo IMPORTANT: Now you need to:
echo 1. Create a new repository on GitHub named 'ghana-post-mcp'
echo 2. Copy the repository URL (e.g., https://github.com/yourusername/ghana-post-mcp.git)
echo 3. Run these commands:
echo.
echo    git remote add origin YOUR_REPOSITORY_URL
echo    git push -u origin main
echo.
echo Replace YOUR_REPOSITORY_URL with your actual GitHub repository URL
echo.

set /p REPO_URL="Enter your GitHub repository URL (or press Enter to skip): "

if not "%REPO_URL%"=="" (
    echo.
    echo Adding remote origin...
    git remote add origin %REPO_URL%
    
    echo.
    echo Pushing to GitHub...
    git push -u origin main
    
    echo.
    echo SUCCESS! Your project has been pushed to GitHub.
    echo Repository URL: %REPO_URL%
) else (
    echo.
    echo Skipped GitHub push. Run these commands manually:
    echo git remote add origin YOUR_REPOSITORY_URL
    echo git push -u origin main
)

echo.
echo Local Git repository setup complete!
pause
