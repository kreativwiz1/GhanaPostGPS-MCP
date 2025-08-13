@echo off
echo Configuring Claude Desktop for Ghana Post MCP Server...
echo.

set "CONFIG_DIR=%APPDATA%\Claude"
set "CONFIG_FILE=%CONFIG_DIR%\claude_desktop_config.json"

echo Creating Claude config directory...
if not exist "%CONFIG_DIR%" mkdir "%CONFIG_DIR%"

echo Writing configuration file...
echo {> "%CONFIG_FILE%"
echo   "mcpServers": {>> "%CONFIG_FILE%"
echo     "ghana-post-gps": {>> "%CONFIG_FILE%"
echo       "command": "node",>> "%CONFIG_FILE%"
echo       "args": ["C:\\Users\\FRANKO\\OneDrive\\Desktop\\ghana-post-mcp\\dist\\index.js"],>> "%CONFIG_FILE%"
echo       "env": {}>> "%CONFIG_FILE%"
echo     }>> "%CONFIG_FILE%"
echo   }>> "%CONFIG_FILE%"
echo }>> "%CONFIG_FILE%"

echo.
echo Configuration file created at: %CONFIG_FILE%
echo.
echo Next steps:
echo 1. Restart Claude Desktop completely
echo 2. Test with: "Look up GPS address GA-554-3608"
echo.
pause
