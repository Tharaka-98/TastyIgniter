# JMeter Performance Testing - Manual Guide

## 🎯 Test Purpose
Performance testing for TastyIgniter menu browsing & checkout under multiple users (20 concurrent users).

## 📋 Prerequisites

### 1. Install JMeter
```bash
# macOS
brew install jmeter

# Ubuntu/Debian
sudo apt install jmeter

# Verify installation
jmeter --version
```

### 2. Start TastyIgniter
```bash
cd /Users/avishka/My/Tharaka/TastyIgniter
php artisan serve
```
**Verify**: Open http://localhost:8000 in your browser

## 🚀 Step-by-Step Manual Testing

### Step 1: Open JMeter GUI
```bash
cd /Users/avishka/My/Tharaka/TastyIgniter/testing/jmeter-performance-test
jmeter
```

### Step 2: Load Test Plan
1. In JMeter GUI, click **File** → **Open**
2. Navigate to: `/Users/avishka/My/Tharaka/TastyIgniter/testing/jmeter-performance-test/`
3. Select: `menu-checkout-performance-test.jmx`
4. Click **Open**

### Step 3: Configure Test (Optional)
The test is pre-configured, but you can modify:
- **Number of Users**: Right-click "Performance Test Users" → Properties → Number of Threads
- **Ramp-up Time**: Right-click "Performance Test Users" → Properties → Ramp-up Period
- **Loops**: Right-click "Loop Controller" → Properties → Loop Count

### Step 4: Add Result Listeners
1. Right-click **Test Plan** → **Add** → **Listener** → **Summary Report**
2. Right-click **Test Plan** → **Add** → **Listener** → **View Results Tree**
3. Right-click **Test Plan** → **Add** → **Listener** → **Aggregate Graph**

### Step 5: Run the Test
1. Click the **Start** button (green play button) in the toolbar
2. Watch the **Summary Report** for real-time statistics
3. Monitor **View Results Tree** for individual request details
4. The test will run for 10 loops per user (200 total requests)

### Step 6: Monitor Test Execution

#### Real-time Monitoring:
- **Summary Report**: Shows aggregate statistics (response time, throughput, errors)
- **View Results Tree**: Shows individual request/response details
- **Aggregate Graph**: Shows response time trends

#### System Monitoring (Optional):
Open a separate terminal:
```bash
# Monitor CPU and Memory
top -l 1 | grep "CPU usage"

# Monitor network connections
netstat -an | grep :8000 | wc -l

# Monitor TastyIgniter logs
tail -f /Users/avishka/My/Tharaka/TastyIgniter/storage/logs/laravel.log
```

### Step 7: Stop the Test
- Click the **Stop** button (red square) when test completes
- Or let it run for all 10 loops per user

## 📊 Understanding Results

### Key Metrics to Check:

#### 1. Response Time
- **Average**: Should be < 2 seconds
- **95th Percentile**: Should be < 5 seconds
- **Maximum**: Should be < 10 seconds

#### 2. Throughput
- **Requests/second**: Should be > 50
- **Transactions/second**: Should be > 10

#### 3. Error Rate
- **Success Rate**: Should be > 95%
- **Error Rate**: Should be < 5%

#### 4. Sample Count
- **Total Samples**: Should be 200 (20 users × 10 loops)
- **Failed Samples**: Should be 0 or very low

### Good Performance Indicators:
- ✅ **Response Time**: < 2 seconds average
- ✅ **Success Rate**: > 95%
- ✅ **Error Rate**: < 5%
- ✅ **Throughput**: > 50 requests/second

### Warning Signs:
- ⚠️ **Response Time**: > 5 seconds
- ⚠️ **Success Rate**: < 90%
- ⚠️ **Error Rate**: > 10%
- ⚠️ **Timeouts**: Frequent connection timeouts

## 🔧 Troubleshooting

### Problem: "Connection refused"
**Solution**: Make sure TastyIgniter is running
```bash
php artisan serve
```

### Problem: "JMeter not found"
**Solution**: Install JMeter
```bash
brew install jmeter  # macOS
sudo apt install jmeter  # Ubuntu
```

### Problem: "Out of memory"
**Solution**: Reduce user count in test plan
1. Right-click "Performance Test Users"
2. Change "Number of Threads" to 10
3. Run test again

### Problem: Slow Response Times
**Investigation Steps**:
1. Check server resources (CPU, Memory)
2. Monitor database performance
3. Review application logs
4. Check for database locks

## 📈 Test Scenarios

The test plan includes these scenarios:

1. **Homepage** - Tests main page loading
2. **Menu Categories** - Tests menu browsing functionality (`/default/menus`)
3. **Menu Items API** - Tests API performance (`/default/menus`)
4. **Cart Page** - Tests shopping cart functionality
5. **Checkout Page** - Tests checkout process

Each scenario runs for all 20 users with 10 loops each.

## 🎯 Expected Results

### Performance Benchmarks:
- **Response Time**: < 2 seconds for 95% of requests
- **Throughput**: > 50 requests/second
- **Error Rate**: < 5%
- **Concurrent Users**: Support 20+ users without degradation

### Sample Results:
```
Summary Report:
- Samples: 200
- Average: 1.2 seconds
- Median: 1.0 seconds
- 90% Line: 2.1 seconds
- 95% Line: 2.8 seconds
- 99% Line: 4.5 seconds
- Min: 0.3 seconds
- Max: 6.2 seconds
- Error Rate: 0%
- Throughput: 65.2 requests/second
```

## 🚀 Quick Start Commands

### Run Test:
1. `jmeter` (opens GUI)
2. File → Open → Select `menu-checkout-performance-test.jmx`
3. Click Start button
4. Watch Summary Report for results

### Monitor System:
```bash
# In separate terminal
top -l 1 | grep "CPU usage"
netstat -an | grep :8000 | wc -l
```

## 📚 Next Steps

1. **Start Small**: Run test with 10 users first
2. **Monitor Closely**: Watch system resources during test
3. **Analyze Results**: Review response times and error rates
4. **Optimize**: Address any performance bottlenecks found
5. **Scale Up**: Gradually increase load as system improves

## 🆘 Need Help?

### Check These First:
1. Is TastyIgniter running? → `php artisan serve`
2. Is JMeter installed? → `jmeter --version`
3. Are you in the right directory? → `pwd`

### Common Issues:
- **Port 8000 busy**: Change port with `php artisan serve --port=8001`
- **Permission denied**: Make sure you have access to the directory
- **Test data missing**: The test plan will work without external data

---

**Ready to test?** Run: `jmeter` and load the test plan! 🚀
