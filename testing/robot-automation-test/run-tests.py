#!/usr/bin/env python3
"""
TastyIgniter Robot Framework Test Runner
Python-based test runner with advanced features
"""

import os
import sys
import subprocess
import argparse
import json
from pathlib import Path
from typing import List, Dict, Optional

class RobotTestRunner:
    """Robot Framework test runner with advanced features"""

    def __init__(self):
        self.project_root = Path(__file__).parent.parent
        self.test_dir = self.project_root / "robot-automation-test"
        self.reports_dir = self.test_dir / "reports"
        self.screenshots_dir = self.test_dir / "screenshots"

        # Ensure directories exist
        self.reports_dir.mkdir(exist_ok=True)
        self.screenshots_dir.mkdir(exist_ok=True)

    def check_prerequisites(self) -> bool:
        """Check if all prerequisites are met"""
        print("🔍 Checking prerequisites...")

        # Check Python version
        if sys.version_info < (3, 8):
            print("❌ Python 3.8 or higher is required")
            return False

        # Check if Robot Framework is installed
        try:
            import robot
            print(f"✅ Robot Framework {robot.__version__} found")
        except ImportError:
            print("❌ Robot Framework not found. Installing...")
            subprocess.run([sys.executable, "-m", "pip", "install", "-r", "requirements.txt"])

        # Check if application is running
        try:
            import requests
            response = requests.get("http://localhost:8000", timeout=5)
            print("✅ TastyIgniter application is running")
        except:
            print("⚠️  TastyIgniter application may not be running on localhost:8000")
            print("   Please start the application before running tests")

        return True

    def load_test_config(self) -> Dict:
        """Load test configuration from settings.py"""
        config_file = self.test_dir / "config" / "settings.py"
        if config_file.exists():
            # Read and parse settings.py
            with open(config_file, 'r') as f:
                content = f.read()
                # Simple extraction of key variables
                config = {}
                for line in content.split('\n'):
                    if '=' in line and not line.strip().startswith('#'):
                        key, value = line.split('=', 1)
                        key = key.strip()
                        value = value.strip().strip('"\'')
                        config[key] = value
                return config
        return {}

    def build_robot_command(self, test_file: str, options: Dict) -> List[str]:
        """Build Robot Framework command"""
        cmd = ["robot"]

        # Output directory
        cmd.extend(["--outputdir", str(self.reports_dir)])

        # Log level
        cmd.extend(["--loglevel", options.get("loglevel", "INFO")])

        # Tags
        if options.get("include"):
            cmd.extend(["--include", options["include"]])
        if options.get("exclude"):
            cmd.extend(["--exclude", options["exclude"]])
        if options.get("tags"):
            cmd.extend(["--include", options["tags"]])

        # Browser options
        if options.get("browser"):
            os.environ["BROWSER"] = options["browser"]
        if options.get("headless"):
            os.environ["HEADLESS"] = "true"

        # Test file
        cmd.append(test_file)

        return cmd

    def run_tests(self, test_file: str, options: Dict) -> bool:
        """Run Robot Framework tests"""
        print(f"🚀 Running tests: {test_file}")

        # Build command
        cmd = self.build_robot_command(test_file, options)

        print(f"📝 Command: {' '.join(cmd)}")

        # Run tests
        try:
            result = subprocess.run(cmd, cwd=self.project_root, check=True)
            print("✅ Tests completed successfully")
            return True
        except subprocess.CalledProcessError as e:
            print(f"❌ Tests failed with exit code {e.returncode}")
            return False

    def run_smoke_tests(self, options: Dict) -> bool:
        """Run smoke tests"""
        print("🔥 Running smoke tests...")
        return self.run_tests("robot-automation-test/tests/00_smoke_tests.robot", options)

    def run_registration_tests(self, options: Dict) -> bool:
        """Run registration tests"""
        print("👤 Running registration tests...")
        return self.run_tests("robot-automation-test/tests/01_user_registration.robot", options)

    def run_login_tests(self, options: Dict) -> bool:
        """Run login tests"""
        print("🔐 Running login tests...")
        return self.run_tests("robot-automation-test/tests/02_user_login.robot", options)

    def run_order_tests(self, options: Dict) -> bool:
        """Run order placement tests"""
        print("🛒 Running order placement tests...")
        return self.run_tests("robot-automation-test/tests/03_order_placement.robot", options)

    def run_manual_tests(self, options: Dict) -> bool:
        """Run manual tests"""
        print("👥 Running manual tests...")
        return self.run_tests("robot-automation-test/tests/04_manual_testing.robot", options)

    def run_api_tests(self, options: Dict) -> bool:
        """Run API tests"""
        print("🌐 Running API tests...")
        return self.run_tests("robot-automation-test/tests/05_api_testing.robot", options)

    def run_performance_tests(self, options: Dict) -> bool:
        """Run performance tests"""
        print("⚡ Running performance tests...")
        return self.run_tests("robot-automation-test/tests/06_performance_tests.robot", options)

    def run_driver_assignment_tests(self, options: Dict) -> bool:
        """Run driver assignment tests"""
        print("🚗 Running driver assignment tests...")
        return self.run_tests("robot-automation-test/tests/07_driver_assignment.robot", options)

    def run_order_status_automation_tests(self, options: Dict) -> bool:
        """Run order status automation tests"""
        print("🤖 Running order status automation tests...")
        return self.run_tests("robot-automation-test/tests/08_order_status_automation.robot", options)

    def run_all_tests(self, options: Dict) -> bool:
        """Run all tests"""
        print("🎯 Running all test suites...")
        return self.run_tests("robot-automation-test/tests/", options)

    def generate_report(self) -> str:
        """Generate test report summary"""
        report_file = self.reports_dir / "report.html"
        if report_file.exists():
            return f"📊 Test report available at: {report_file}"
        return "📊 Test report not found"

    def main(self):
        """Main entry point"""
        parser = argparse.ArgumentParser(description="TastyIgniter Robot Framework Test Runner")

        # Test selection
        parser.add_argument("command", choices=[
            "all", "smoke", "registration", "login", "order",
            "manual", "api", "performance", "driver", "automation"
        ], help="Test suite to run")

        # Browser options
        parser.add_argument("--browser", choices=["chrome", "firefox"],
                          default="chrome", help="Browser to use")
        parser.add_argument("--headless", action="store_true",
                          help="Run in headless mode")

        # Test filtering
        parser.add_argument("--include", help="Include tests with tags")
        parser.add_argument("--exclude", help="Exclude tests with tags")
        parser.add_argument("--tags", help="Run tests with specific tags")

        # Output options
        parser.add_argument("--loglevel", choices=["TRACE", "DEBUG", "INFO", "WARN", "ERROR"],
                          default="INFO", help="Log level")
        parser.add_argument("--output", help="Output directory")

        args = parser.parse_args()

        # Check prerequisites
        if not self.check_prerequisites():
            sys.exit(1)

        # Prepare options
        options = {
            "browser": args.browser,
            "headless": args.headless,
            "include": args.include,
            "exclude": args.exclude,
            "tags": args.tags,
            "loglevel": args.loglevel
        }

        if args.output:
            self.reports_dir = Path(args.output)
            self.reports_dir.mkdir(exist_ok=True)

        # Run tests based on command
        success = False
        if args.command == "all":
            success = self.run_all_tests(options)
        elif args.command == "smoke":
            success = self.run_smoke_tests(options)
        elif args.command == "registration":
            success = self.run_registration_tests(options)
        elif args.command == "login":
            success = self.run_login_tests(options)
        elif args.command == "order":
            success = self.run_order_tests(options)
        elif args.command == "manual":
            success = self.run_manual_tests(options)
        elif args.command == "api":
            success = self.run_api_tests(options)
        elif args.command == "performance":
            success = self.run_performance_tests(options)
        elif args.command == "driver":
            success = self.run_driver_assignment_tests(options)
        elif args.command == "automation":
            success = self.run_order_status_automation_tests(options)

        # Generate report
        print(self.generate_report())

        if success:
            print("🎉 All tests passed!")
            sys.exit(0)
        else:
            print("💥 Some tests failed!")
            sys.exit(1)

if __name__ == "__main__":
    runner = RobotTestRunner()
    runner.main()
