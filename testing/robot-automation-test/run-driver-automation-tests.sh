#!/bin/bash

# Quick execution script for Driver Assignment & Order Status Automation Tests
# This script provides easy commands to run the new functional tests

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default values
BROWSER="chrome"
HEADLESS="false"
OUTPUT_DIR="testing/robot-automation-test/reports"
LOG_LEVEL="INFO"

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to show usage
show_usage() {
    echo "Driver Assignment & Order Status Automation Test Runner"
    echo ""
    echo "Usage: $0 [COMMAND] [OPTIONS]"
    echo ""
    echo "Commands:"
    echo "  driver              Run driver assignment tests"
    echo "  automation          Run order status automation tests"
    echo "  both                Run both test suites"
    echo "  all                 Run all test suites (including new ones)"
    echo ""
    echo "Options:"
    echo "  --browser BROWSER   Set browser (chrome, firefox) [default: chrome]"
    echo "  --headless          Run in headless mode"
    echo "  --output DIR        Set output directory [default: testing/robot-automation-test/reports]"
    echo "  --loglevel LEVEL    Set log level (TRACE, DEBUG, INFO, WARN, ERROR) [default: INFO]"
    echo "  --help              Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 driver"
    echo "  $0 automation --browser firefox"
    echo "  $0 both --headless"
    echo "  $0 all --loglevel DEBUG"
}

# Function to check prerequisites
check_prerequisites() {
    print_status "Checking prerequisites..."

    # Check if Python is installed
    if ! command -v python3 &> /dev/null; then
        print_error "Python 3 is not installed"
        exit 1
    fi

    # Check if Robot Framework is installed
    if ! python3 -c "import robot" &> /dev/null; then
        print_warning "Robot Framework not found. Installing dependencies..."
        pip install -r testing/robot-automation-test/requirements.txt
    fi

    # Check if application is running
    if ! curl -s http://localhost:8000 &> /dev/null; then
        print_warning "TastyIgniter application may not be running on localhost:8000"
        print_warning "Please ensure the application is started before running tests"
    fi

    print_success "Prerequisites check completed"
}

# Function to setup environment
setup_environment() {
    print_status "Setting up test environment..."

    # Create necessary directories
    mkdir -p testing/robot-automation-test/reports
    mkdir -p testing/robot-automation-test/screenshots
    mkdir -p testing/robot-automation-test/logs

    # Set environment variables
    export BROWSER=$BROWSER
    export HEADLESS=$HEADLESS
    export APP_URL="http://localhost:8000"
    export ADMIN_URL="http://localhost:8000/admin"
    export API_URL="http://localhost:8000/api"

    print_success "Environment setup completed"
}

# Function to run driver assignment tests
run_driver_tests() {
    print_status "Running driver assignment tests..."

    python3 testing/robot-automation-test/run-tests.py driver \
        --browser $BROWSER \
        --loglevel $LOG_LEVEL \
        --output $OUTPUT_DIR

    if [ $? -eq 0 ]; then
        print_success "Driver assignment tests completed successfully"
    else
        print_error "Driver assignment tests failed"
        exit 1
    fi
}

# Function to run automation tests
run_automation_tests() {
    print_status "Running order status automation tests..."

    python3 testing/robot-automation-test/run-tests.py automation \
        --browser $BROWSER \
        --loglevel $LOG_LEVEL \
        --output $OUTPUT_DIR

    if [ $? -eq 0 ]; then
        print_success "Order status automation tests completed successfully"
    else
        print_error "Order status automation tests failed"
        exit 1
    fi
}

# Function to run both test suites
run_both_tests() {
    print_status "Running both test suites..."

    run_driver_tests
    run_automation_tests

    print_success "Both test suites completed successfully"
}

# Function to run all tests
run_all_tests() {
    print_status "Running all test suites..."

    python3 testing/robot-automation-test/run-tests.py all \
        --browser $BROWSER \
        --loglevel $LOG_LEVEL \
        --output $OUTPUT_DIR

    if [ $? -eq 0 ]; then
        print_success "All test suites completed successfully"
    else
        print_error "Some test suites failed"
        exit 1
    fi
}

# Parse command line arguments
COMMAND=""
while [[ $# -gt 0 ]]; do
    case $1 in
        --browser)
            BROWSER="$2"
            shift 2
            ;;
        --headless)
            HEADLESS="true"
            shift
            ;;
        --output)
            OUTPUT_DIR="$2"
            shift 2
            ;;
        --loglevel)
            LOG_LEVEL="$2"
            shift 2
            ;;
        --help)
            show_usage
            exit 0
            ;;
        -*)
            print_error "Unknown option: $1"
            show_usage
            exit 1
            ;;
        *)
            if [ -z "$COMMAND" ]; then
                COMMAND="$1"
            else
                print_error "Unknown argument: $1"
                show_usage
                exit 1
            fi
            shift
            ;;
    esac
done

# Default command
if [ -z "$COMMAND" ]; then
    COMMAND="both"
fi

# Main execution
print_status "Starting Driver Assignment & Order Status Automation Test Runner"
print_status "Command: $COMMAND"
print_status "Browser: $BROWSER"
print_status "Headless: $HEADLESS"
print_status "Output Directory: $OUTPUT_DIR"

# Check prerequisites
check_prerequisites

# Setup environment
setup_environment

# Run tests based on command
case $COMMAND in
    "driver")
        run_driver_tests
        ;;
    "automation")
        run_automation_tests
        ;;
    "both")
        run_both_tests
        ;;
    "all")
        run_all_tests
        ;;
    *)
        print_error "Unknown command: $COMMAND"
        show_usage
        exit 1
        ;;
esac

print_success "Test execution completed!"
print_status "View results at: $OUTPUT_DIR/report.html"
print_status "Screenshots available at: testing/robot-automation-test/screenshots/"
