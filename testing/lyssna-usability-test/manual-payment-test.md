# Manual Payment Form Security Testing Guide

## Quick Start - Test Payment Forms for XSS and Injection

Since you have ZAP installed, here's how to test TastyIgniter payment forms manually:

### Step 1: Start OWASP ZAP

**Option A: GUI Mode (Recommended)**
```bash
# Try these commands to start ZAP:
zap.sh
# or
zap
# or
zaproxy
```

**Option B: Command Line Mode**
```bash
# Start ZAP in daemon mode with API
zap.sh -daemon -host 0.0.0.0 -port 8080 -config api.key=test123
```

### Step 2: Configure Browser Proxy

1. **Set Browser Proxy to:**
   - Address: `127.0.0.1`
   - Port: `8080`

2. **Or use ZAP's built-in browser:**
   - In ZAP GUI: Tools → Options → Display
   - Enable "Use browser for authentication"
   - Click "Launch Browser"

### Step 3: Manual Payment Form Testing

#### Test 1: XSS in Special Instructions
1. Navigate to: `http://localhost:8000/checkout`
2. Find "Special Instructions" or "Order Comments" field
3. Enter this payload: `<script>alert('XSS')</script>`
4. Submit the form
5. **Check**: Does the script execute? (If yes = VULNERABLE)

#### Test 2: SQL Injection in Payment Forms
1. In any payment form field, enter: `' OR '1'='1`
2. Submit the form
3. **Check**: Do you see database error messages? (If yes = VULNERABLE)

#### Test 3: Command Injection in Order Comments
1. In order comments field, enter: `; cat /etc/passwd`
2. Submit the form
3. **Check**: Do you see system file contents? (If yes = VULNERABLE)

#### Test 4: Price Manipulation
1. Use browser developer tools (F12)
2. Find price input fields
3. Change values to negative or very low numbers
4. Submit the order
5. **Check**: Does the order process with manipulated prices? (If yes = VULNERABLE)

### Step 4: Automated Testing

Once ZAP is running, you can run our automated tests:

```bash
# Run the automated payment security test
./start-zap-and-test.sh
```

### Step 5: Review Results

1. **Check ZAP Alerts** for vulnerabilities found
2. **Review the generated report** for test results
3. **Focus on these critical issues:**
   - XSS in special instructions
   - SQL injection in payment forms
   - Command injection in order comments
   - Price manipulation vulnerabilities

### Critical Test Payloads

#### XSS Payloads for Special Instructions:
```html
<script>alert('XSS')</script>
<img src=x onerror=alert('XSS')>
javascript:alert('XSS')
<svg onload=alert('XSS')>
<iframe src=javascript:alert('XSS')></iframe>
```

#### SQL Injection Payloads:
```sql
' OR '1'='1
'; DROP TABLE orders; --
' UNION SELECT * FROM users --
1' AND (SELECT COUNT(*) FROM information_schema.tables) > 0 --
```

#### Command Injection Payloads:
```bash
; cat /etc/passwd
| whoami
& dir
`id`
```

#### Price Manipulation Payloads:
```json
{"price": 0.01}
{"quantity": -1}
{"total": 0.01}
```

### Expected Results

- **XSS Vulnerable**: Scripts execute in browser
- **SQL Injection Vulnerable**: Database error messages appear
- **Command Injection Vulnerable**: System commands execute
- **Price Manipulation Vulnerable**: Orders process with manipulated prices

### Next Steps After Testing

1. **Document all vulnerabilities found**
2. **Prioritize critical issues** (XSS, SQL injection)
3. **Implement security fixes**:
   - Input validation
   - Output encoding
   - CSRF protection
   - Parameterized queries
4. **Re-test after fixes**
5. **Generate security report**

### Quick Commands

```bash
# Start ZAP
zap.sh -daemon -host 0.0.0.0 -port 8080 -config api.key=test123

# Run automated tests
./start-zap-and-test.sh

# Check if ZAP is running
curl http://localhost:8090/JSON/core/view/version
```

This manual approach will help you identify payment form security vulnerabilities in TastyIgniter quickly and effectively.
