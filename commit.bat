@echo off
echo Committing Ghana Post MCP Server to GitHub...
echo.

echo Checking Git status...
git status

echo.
echo Adding all files...
git add .

echo.
echo Creating initial commit...
git commit -m "Initial commit: Ghana Post MCP Server

- Complete MCP server implementation with 4 tools
- GPS address lookup with real Ghana Post API
- Address validation and batch processing
- Coordinate generation for nearby locations
- TypeScript implementation with proper error handling
- Ready for Claude Desktop integration"

echo.
echo Commit completed successfully!
echo.
echo Next step: Add your GitHub repository as remote origin
echo Example: git remote add origin https://github.com/yourusername/ghana-post-mcp.git
echo Then: git push -u origin main
echo.
pause
