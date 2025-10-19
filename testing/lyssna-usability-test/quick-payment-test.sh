#!/bin/bash

# Quick Payment Form Security Test for TastyIgniter
# This script focuses specifically on testing payment forms for XSS and injection vulnerabilities

# Configuration
TARGET_URL="http://localhost:8000"
ZAP_HOST="localhost"
ZAP_PORT="8090"
API_KEY="your-secure-api-key-here"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}TastyIgniter Payment Form Security Test${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if TastyIgniter is running
echo -e "${YELLOW}Checking TastyIgniter accessibility...${NC}"
if ! curl -s --head "$TARGET_URL" > /dev/null; then
    echo -e "${RED}Error: Cannot access TastyIgniter at $TARGET_URL${NC}"
    echo "Please ensure TastyIgniter is running on localhost:8000"
    exit 1
fi
echo -e "${GREEN}TastyIgniter is accessible${NC}"

# Check if ZAP is running
echo -e "${YELLOW}Checking ZAP API accessibility...${NC}"
if ! curl -s "http://$ZAP_HOST:$ZAP_PORT/JSON/core/view/version" > /dev/null; then
    echo -e "${RED}Error: Cannot access ZAP API at $ZAP_HOST:$ZAP_PORT${NC}"
    echo "Please ensure ZAP is running with API enabled"
    echo "Start ZAP with: zap.sh -daemon -host 0.0.0.0 -port 8080 -config api.key=$API_KEY"
    exit 1
fi
echo -e "${GREEN}ZAP API is accessible${NC}"

# Function to test specific payment endpoints
test_payment_endpoints() {
    echo -e "${YELLOW}Testing payment endpoints for vulnerabilities...${NC}"

    # Payment endpoints to test
    local endpoints=(
        "/checkout"
        "/checkout/payment"
        "/api/orders"
        "/api/payments"
        "/api/cart/update"
    )

    for endpoint in "${endpoints[@]}"; do
        echo -e "${BLUE}Testing endpoint: $endpoint${NC}"

        # Test XSS in special instructions
        curl -s -X POST "$TARGET_URL$endpoint" \
            -H "Content-Type: application/x-www-form-urlencoded" \
            -d "special_instructions=<script>alert('XSS')</script>" \
            -d "delivery_comment=<img src=x onerror=alert('XSS')>" \
            -d "order_comment=javascript:alert('XSS')" \
            > /dev/null

        # Test SQL injection
        curl -s -X POST "$TARGET_URL$endpoint" \
            -H "Content-Type: application/x-www-form-urlencoded" \
            -d "order_id=1' OR '1'='1" \
            -d "customer_id=1'; DROP TABLE orders; --" \
            -d "payment_amount=100' UNION SELECT * FROM users --" \
            > /dev/null

        # Test command injection
        curl -s -X POST "$TARGET_URL$endpoint" \
            -H "Content-Type: application/x-www-form-urlencoded" \
            -d "order_notes=; cat /etc/passwd" \
            -d "delivery_instructions=| whoami" \
            -d "special_instructions=& dir" \
            > /dev/null

        # Test price manipulation
        curl -s -X POST "$TARGET_URL$endpoint" \
            -H "Content-Type: application/x-www-form-urlencoded" \
            -d "price=0.01" \
            -d "quantity=-1" \
            -d "total=0.01" \
            > /dev/null

        echo -e "${GREEN}Completed testing $endpoint${NC}"
    done
}

# Function to run ZAP spider on payment forms
run_zap_spider() {
    echo -e "${YELLOW}Running ZAP spider on payment forms...${NC}"

    # Start spider
    curl -s "http://$ZAP_HOST:$ZAP_PORT/JSON/spider/action/scan/?apikey=$API_KEY&url=$TARGET_URL" > /dev/null

    # Wait for spider to complete
    while true; do
        status=$(curl -s "http://$ZAP_HOST:$ZAP_PORT/JSON/spider/view/status/?apikey=$API_KEY" | grep -o '"status":"[^"]*"' | cut -d'"' -f4)
        if [ "$status" = "100" ]; then
            echo -e "${GREEN}Spider completed${NC}"
            break
        elif [ "$status" = "-1" ]; then
            echo -e "${RED}Spider failed${NC}"
            break
        fi
        echo -e "${YELLOW}Spider progress: $status%${NC}"
        sleep 5
    done
}

# Function to run ZAP active scan on payment forms
run_zap_active_scan() {
    echo -e "${YELLOW}Running ZAP active scan on payment forms...${NC}"

    # Start active scan
    curl -s "http://$ZAP_HOST:$ZAP_PORT/JSON/ascan/action/scan/?apikey=$API_KEY&url=$TARGET_URL" > /dev/null

    # Wait for active scan to complete
    while true; do
        status=$(curl -s "http://$ZAP_HOST:$ZAP_PORT/JSON/ascan/view/status/?apikey=$API_KEY" | grep -o '"status":"[^"]*"' | cut -d'"' -f4)
        if [ "$status" = "100" ]; then
            echo -e "${GREEN}Active scan completed${NC}"
            break
        elif [ "$status" = "-1" ]; then
            echo -e "${RED}Active scan failed${NC}"
            break
        fi
        echo -e "${YELLOW}Active scan progress: $status%${NC}"
        sleep 10
    done
}

# Function to get security alerts
get_security_alerts() {
    echo -e "${YELLOW}Retrieving security alerts...${NC}"

    # Get alerts from ZAP
    alerts=$(curl -s "http://$ZAP_HOST:$ZAP_PORT/JSON/core/view/alerts/?apikey=$API_KEY")

    # Count different types of alerts
    xss_count=$(echo "$alerts" | grep -o '"name":"Cross Site Scripting"' | wc -l)
    sql_count=$(echo "$alerts" | grep -o '"name":"SQL Injection"' | wc -l)
    csrf_count=$(echo "$alerts" | grep -o '"name":"Cross Site Request Forgery"' | wc -l)

    echo -e "${BLUE}Security Alert Summary:${NC}"
    echo "XSS vulnerabilities: $xss_count"
    echo "SQL Injection vulnerabilities: $sql_count"
    echo "CSRF vulnerabilities: $csrf_count"

    # Show high-risk alerts
    echo -e "${YELLOW}High-risk alerts:${NC}"
    echo "$alerts" | grep -A 5 -B 5 '"risk":"High"' || echo "No high-risk alerts found"
}

# Function to generate payment security report
generate_payment_report() {
    echo -e "${YELLOW}Generating payment security report...${NC}"

    local timestamp=$(date +"%Y%m%d_%H%M%S")
    local report_file="payment-security-report-$timestamp.html"

    # Generate HTML report
    cat > "$report_file" << EOF
<!DOCTYPE html>
<html>
<head>
    <title>TastyIgniter Payment Security Test Report</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .header { background-color: #f0f0f0; padding: 20px; border-radius: 5px; }
        .alert { margin: 10px 0; padding: 15px; border-left: 5px solid #ff6b6b; background-color: #ffe0e0; }
        .high { border-left-color: #ff0000; }
        .medium { border-left-color: #ffa500; }
        .low { border-left-color: #ffff00; }
        .summary { background-color: #e8f5e8; padding: 15px; border-radius: 5px; margin: 20px 0; }
    </style>
</head>
<body>
    <div class="header">
        <h1>TastyIgniter Payment Security Test Report</h1>
        <p><strong>Target URL:</strong> $TARGET_URL</p>
        <p><strong>Test Date:</strong> $(date)</p>
        <p><strong>Focus:</strong> Payment forms, special instructions, and order processing</p>
    </div>

    <div class="summary">
        <h2>Payment Security Test Summary</h2>
        <p>This test focused specifically on payment form security vulnerabilities including:</p>
        <ul>
            <li>XSS in special instructions fields</li>
            <li>SQL injection in payment processing</li>
            <li>Command injection in order comments</li>
            <li>Price manipulation vulnerabilities</li>
            <li>CSRF on payment submission</li>
        </ul>
    </div>

    <h2>Test Results</h2>
    <p>Please review the ZAP alerts for detailed vulnerability information.</p>

    <h2>Recommendations</h2>
    <ul>
        <li><strong>Input Validation:</strong> Implement strict validation for all payment form inputs</li>
        <li><strong>Output Encoding:</strong> Properly encode all user input when displaying</li>
        <li><strong>CSRF Protection:</strong> Implement CSRF tokens on all payment forms</li>
        <li><strong>SQL Injection Prevention:</strong> Use parameterized queries for all database operations</li>
        <li><strong>Price Validation:</strong> Server-side validation of all price calculations</li>
    </ul>
</body>
</html>
EOF

    echo -e "${GREEN}Payment security report generated: $report_file${NC}"
}

# Main execution
echo -e "${BLUE}Starting Payment Form Security Test...${NC}"

# Test payment endpoints
test_payment_endpoints

# Run ZAP spider
run_zap_spider

# Run ZAP active scan
run_zap_active_scan

# Get security alerts
get_security_alerts

# Generate report
generate_payment_report

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Payment Security Test Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Next Steps:${NC}"
echo "1. Review the generated HTML report"
echo "2. Check ZAP alerts for specific vulnerabilities"
echo "3. Focus on payment form security issues"
echo "4. Implement fixes for critical vulnerabilities"
echo "5. Re-run tests to verify fixes"
echo ""
echo -e "${BLUE}Payment Security Testing Complete!${NC}"

