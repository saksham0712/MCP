#!/usr/bin/env pwsh

# ChatGPT Proxy Startup Script
Write-Host "🤖 Starting ChatGPT Proxy Server..." -ForegroundColor Green

# Check if OpenAI API key is set
if (-not $env:OPENAI_API_KEY -and -not (Get-Content .env | Select-String "OPENAI_API_KEY=")) {
    Write-Host "⚠️  Warning: OpenAI API key not found in .env file" -ForegroundColor Yellow
    Write-Host "   Please add your OpenAI API key to the .env file:" -ForegroundColor Yellow
    Write-Host "   OPENAI_API_KEY=your_api_key_here" -ForegroundColor Cyan
}

# Kill any existing server on port 3001
$existingProcess = Get-Process -Name node -ErrorAction SilentlyContinue | 
    Where-Object { (netstat -ano | findstr ":3001") -match $_.Id }
if ($existingProcess) {
    Write-Host "🔄 Stopping existing server on port 3001..." -ForegroundColor Yellow
    Stop-Process -Id $existingProcess.Id -Force
    Start-Sleep -Seconds 2
}

# Start the ChatGPT proxy server
Write-Host "🌟 Starting ChatGPT Proxy Server on port 3001..." -ForegroundColor Cyan
Write-Host "Health check: http://localhost:3001/health" -ForegroundColor Cyan
Write-Host "Chat interface: file:///$PWD/chatgpt-interface.html" -ForegroundColor Cyan
Write-Host ""
Write-Host "📝 This proxy enables ChatGPT to use MCP tools:" -ForegroundColor Green
Write-Host "   • File system operations" -ForegroundColor White
Write-Host "   • System information" -ForegroundColor White
Write-Host "   • Web scraping" -ForegroundColor White
Write-Host "   • Command execution" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop the proxy" -ForegroundColor Yellow
Write-Host "===========================================" -ForegroundColor Green

try {
    node chatgpt-proxy.js
} catch {
    Write-Host "❌ Failed to start ChatGPT proxy: $_" -ForegroundColor Red
    exit 1
}