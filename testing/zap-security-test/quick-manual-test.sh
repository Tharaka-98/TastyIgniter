#!/bin/bash

# Quick Manual Payment Security Testing Script
# This script helps you start ZAP and provides testing guidance

echo "🔒 TastyIgniter Manual Payment Security Testing"
echo "==============================================="
echo ""

# Check if TastyIgniter is running
echo "✅ Checking TastyIgniter..."
if curl -s --head http://localhost:8000 > /dev/null; then
    echo "✅ TastyIgniter is running on localhost:8000"
else
    echo "❌ TastyIgniter is not running on localhost:8000"
    echo "Please start TastyIgniter first:"
    echo "  php artisan serve"
    exit 1
fi

echo ""
echo "🔍 Starting OWASP ZAP for Manual Testing..."
echo ""

# Try to start ZAP
if command -v zap.sh >/dev/null 2>&1; then
    echo "Starting ZAP with zap.sh..."
    zap.sh &
    ZAP_PID=$!
elif command -v zap >/dev/null 2>&1; then
    echo "Starting ZAP with zap..."
    zap &
    ZAP_PID=$!
elif command -v zaproxy >/dev/null 2>&1; then
    echo "Starting ZAP with zaproxy..."
    zaproxy &
    ZAP_PID=$!
else
    echo "❌ ZAP not found in PATH"
    echo ""
    echo "Please install ZAP first:"
    echo "  macOS: brew install zaproxy"
    echo "  Ubuntu: sudo apt install zaproxy"
    echo "  Or download from: https://www.zaproxy.org/download/"
    exit 1
fi

echo "⏳ Waiting for ZAP to start..."
sleep 5

echo ""
echo "📋 Manual Testing Steps:"
echo "========================"
echo ""
echo "1. 🔧 Configure Browser Proxy:"
echo "   - Address: 127.0.0.1"
echo "   - Port: 8080"
echo "   - Or use ZAP's built-in browser"
echo ""
echo "2. 🌐 Navigate to TastyIgniter:"
echo "   - Open browser with proxy"
echo "   - Go to: http://localhost:8000"
echo "   - Login/register account"
echo "   - Add items to cart"
echo "   - Proceed to checkout"
echo ""
echo "3. 🧪 Test Special Instructions Field (XSS):"
echo "   - Find 'Special Instructions' field"
echo "   - Enter: <script>alert('XSS')</script>"
echo "   - Submit form"
echo "   - Check if script executes"
echo ""
echo "4. 🗄️ Test SQL Injection:"
echo "   - In any payment field, enter: ' OR '1'='1"
echo "   - Submit form"
echo "   - Check for database errors"
echo ""
echo "5. 💰 Test Price Manipulation:"
echo "   - Use browser dev tools (F12)"
echo "   - Find price fields"
echo "   - Change to negative/very low values"
echo "   - Submit order"
echo ""
echo "6. 📊 Check ZAP Alerts:"
echo "   - Open ZAP GUI"
echo "   - Go to Alerts tab"
echo "   - Look for vulnerabilities"
echo ""
echo "7. 📄 Generate Report:"
echo "   - In ZAP: Report → Generate Report"
echo "   - Choose HTML format"
echo "   - Save report"
echo ""

echo "🎯 Critical Test Payloads:"
echo "=========================="
echo ""
echo "XSS Payloads for Special Instructions:"
echo "  <script>alert('XSS')</script>"
echo "  <img src=x onerror=alert('XSS')>"
echo "  <body onload=alert('XSS')>"
echo ""
echo "SQL Injection Payloads:"
echo "  ' OR '1'='1"
echo "  '; DROP TABLE orders; --"
echo "  ' UNION SELECT * FROM users --"
echo ""
echo "Command Injection Payloads:"
echo "  ; cat /etc/passwd"
echo "  | whoami"
echo "  & dir"
echo ""

echo "📚 Detailed Testing Guide:"
echo "============================"
echo "See: manual-payment-security-testing.md"
echo ""

echo "✅ Ready for Manual Testing!"
echo "============================="
echo ""
echo "Next steps:"
echo "1. Configure browser proxy to 127.0.0.1:8080"
echo "2. Navigate to http://localhost:8000"
echo "3. Follow the testing steps above"
echo "4. Check ZAP alerts for vulnerabilities"
echo "5. Generate security report"
echo ""
echo "🔍 Focus Areas:"
echo "- Special Instructions field (XSS)"
echo "- Payment form inputs (SQL injection)"
echo "- Order comments (Command injection)"
echo "- Price validation (Manipulation)"
echo ""
echo "Happy Testing! 🚀"
