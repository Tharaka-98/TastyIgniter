#!/bin/bash

# TastyIgniter Robot Framework Test Runner
# This script provides convenient commands to run Robot Framework tests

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
OUTPUT_DIR="reports"
TEST_DIR="tests"
TAGS=""
INCLUDE=""
EXCLUDE=""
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
    echo "TastyIgniter Robot Framework Test Runner"
    echo ""
    echo "Usage: $0 [COMMAND] [OPTIONS]"
    echo ""
    echo "Commands:"
    echo "  all                 Run all test suites"
    echo "  registration       Run user registration tests"
    echo "  login              Run user login tests"
    echo "  order              Run order placement tests"
    echo "  manual             Run manual testing scenarios"
    echo "  api                 Run API tests"
    echo "  driver              Run driver assignment tests"
    echo "  automation          Run order status automation tests"
    echo "  e2e                Run end-to-end tests"
    echo "  smoke              Run smoke tests"
    echo "  regression         Run regression tests"
    echo ""
    echo "Options:"
    echo "  --browser BROWSER   Set browser (chrome, firefox) [default: chrome]"
    echo "  --headless          Run in headless mode"
    echo "  --output DIR        Set output directory [default: robot-automation-test/reports]"
    echo "  --tags TAGS         Run tests with specific tags"
    echo "  --include TAGS      Include tests with tags"
    echo "  --exclude TAGS      Exclude tests with tags"
    echo "  --loglevel LEVEL    Set log level (TRACE, DEBUG, INFO, WARN, ERROR) [default: INFO]"
    echo "  --help              Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 all"
    echo "  $0 registration --browser firefox"
    echo "  $0 order --headless --tags positive"
    echo "  $0 api --include api --exclude manual"
    echo "  $0 e2e --tags e2e --loglevel DEBUG"
}

# Function to check prerequisites
check_prerequisites() {
    print_status "Checking prerequisites..."

    # Check if Python is installed
    if ! command -v python3 &> /dev/null; then
        print_error "Python 3 is not installed"
        exit 1
    fi

    # Activate virtual environment if it exists
    if [ -d "robot-env" ]; then
        print_status "Activating virtual environment..."
        source robot-env/bin/activate
    fi

    # Check if Robot Framework is installed
    if ! python3 -c "import robot" &> /dev/null; then
        print_warning "Robot Framework not found. Installing dependencies..."
        if [ -d "robot-env" ]; then
            source robot-env/bin/activate
            python -m pip install -r requirements.txt
        else
            python3 -m pip install --user -r requirements.txt
        fi
    fi

    # Check if application is running
    if ! curl -s http://localhost:8000 &> /dev/null; then
        print_warning "TastyIgniter application may not be running on localhost:8000"
        print_warning "Please ensure the application is started before running tests"
    fi

    print_success "Prerequisites check completed"
}

# Function to setup test environment
setup_environment() {
    print_status "Setting up test environment..."

    # Activate virtual environment if it exists
    if [ -d "robot-env" ]; then
        print_status "Activating virtual environment..."
        source robot-env/bin/activate
    fi

    # Create necessary directories
    mkdir -p reports
    mkdir -p screenshots
    mkdir -p logs

    # Set environment variables
    export BROWSER=$BROWSER
    export HEADLESS=$HEADLESS
    export APP_URL="http://localhost:8000"
    export ADMIN_URL="http://localhost:8000/admin"
    export API_URL="http://localhost:8000/api"

    print_success "Environment setup completed"
}

# Function to run tests
run_tests() {
    local test_file=$1
    local description=$2

    print_status "Running $description..."

    # Build robot command
    local robot_cmd="robot"
    robot_cmd="$robot_cmd --outputdir $OUTPUT_DIR"
    robot_cmd="$robot_cmd --loglevel $LOG_LEVEL"

    if [ -n "$TAGS" ]; then
        robot_cmd="$robot_cmd --include $TAGS"
    fi

    if [ -n "$INCLUDE" ]; then
        robot_cmd="$robot_cmd --include $INCLUDE"
    fi

    if [ -n "$EXCLUDE" ]; then
        robot_cmd="$robot_cmd --exclude $EXCLUDE"
    fi

    robot_cmd="$robot_cmd $test_file"

    print_status "Executing: $robot_cmd"

    # Run the tests
    if eval $robot_cmd; then
        print_success "$description completed successfully"
        print_status "Reports available at: $OUTPUT_DIR/report.html"
    else
        print_error "$description failed"
        print_status "Check logs at: $OUTPUT_DIR/log.html"
        exit 1
    fi
}

# Function to run all tests
run_all_tests() {
    print_status "Running all test suites..."
    run_tests "$TEST_DIR" "All test suites"
}

# Function to run specific test suite
run_test_suite() {
    local suite_name=$1
    local test_file=""
    local description=""

    case $suite_name in
        "registration")
            test_file="$TEST_DIR/01_user_registration.robot"
            description="User registration tests"
            ;;
        "login")
            test_file="$TEST_DIR/02_user_login.robot"
            description="User login tests"
            ;;
        "order")
            test_file="$TEST_DIR/03_order_placement.robot"
            description="Order placement tests"
            ;;
        "manual")
            test_file="$TEST_DIR/04_manual_testing.robot"
            description="Manual testing scenarios"
            ;;
        "api")
            test_file="$TEST_DIR/05_api_testing.robot"
            description="API tests"
            ;;
        "driver")
            test_file="$TEST_DIR/07_driver_assignment.robot"
            description="Driver assignment tests"
            ;;
        "automation")
            test_file="$TEST_DIR/08_order_status_automation.robot"
            description="Order status automation tests"
            ;;
        "e2e")
            test_file="$TEST_DIR"
            TAGS="e2e"
            description="End-to-end tests"
            ;;
        "smoke")
            test_file="$TEST_DIR"
            TAGS="smoke"
            description="Smoke tests"
            ;;
        "regression")
            test_file="$TEST_DIR"
            TAGS="regression"
            description="Regression tests"
            ;;
        *)
            print_error "Unknown test suite: $suite_name"
            show_usage
            exit 1
            ;;
    esac

    run_tests "$test_file" "$description"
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
        --tags)
            TAGS="$2"
            shift 2
            ;;
        --include)
            INCLUDE="$2"
            shift 2
            ;;
        --exclude)
            EXCLUDE="$2"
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
    COMMAND="all"
fi

# Main execution
print_status "Starting TastyIgniter Robot Framework Test Runner"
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
    "all")
        run_all_tests
        ;;
    "registration"|"login"|"order"|"manual"|"api"|"driver"|"automation"|"e2e"|"smoke"|"regression")
        run_test_suite "$COMMAND"
        ;;
    *)
        print_error "Unknown command: $COMMAND"
        show_usage
        exit 1
        ;;
esac

print_success "Test execution completed!"
print_status "View results at: $OUTPUT_DIR/report.html"
