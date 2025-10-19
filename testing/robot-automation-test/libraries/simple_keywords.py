# -*- coding: utf-8 -*-
"""
Simple keywords for TastyIgniter Robot Framework tests
"""

from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
import time

class SimpleKeywords:
    """Simple keywords for TastyIgniter testing"""

    def __init__(self):
        self.builtin = BuiltIn()

    @keyword
    def wait_for_page_load(self, timeout=10):
        """Wait for page to load completely"""
        try:
            # Use Robot Framework's built-in wait
            self.builtin.wait_until_page_contains_element("//body", timeout=f"{timeout}s")
            time.sleep(1)  # Additional wait for dynamic content
            return True
        except Exception as e:
            self.builtin.log(f"Page did not load within timeout: {e}", "ERROR")
            return False

    @keyword
    def wait_for_success_message(self, message, timeout=10):
        """Wait for success message to appear"""
        try:
            self.builtin.wait_until_page_contains(message, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Success message '{message}' did not appear: {e}", "ERROR")
            return False

    @keyword
    def wait_for_error_message(self, message, timeout=10):
        """Wait for error message to appear"""
        try:
            self.builtin.wait_until_page_contains(message, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Error message '{message}' did not appear: {e}", "ERROR")
            return False

    @keyword
    def wait_for_text_to_appear(self, text, timeout=10):
        """Wait for text to appear on page"""
        try:
            self.builtin.wait_until_page_contains(text, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Text '{text}' did not appear: {e}", "ERROR")
            return False

    @keyword
    def verify_text_present(self, text):
        """Verify text is present on page"""
        try:
            self.builtin.page_should_contain(text)
            return True
        except Exception as e:
            self.builtin.log(f"Text '{text}' not found: {e}", "ERROR")
            return False

    @keyword
    def get_current_time(self):
        """Get current timestamp"""
        return int(time.time())

    @keyword
    def take_screenshot(self, filename=None):
        """Take screenshot and save"""
        if not filename:
            timestamp = int(time.time())
            filename = f"screenshot_{timestamp}.png"

        try:
            self.builtin.capture_page_screenshot(filename)
            self.builtin.log(f"Screenshot saved: {filename}")
            return filename
        except Exception as e:
            self.builtin.log(f"Failed to take screenshot: {e}", "ERROR")
            return None

# Create instance and expose keywords
simple_keywords = SimpleKeywords()

# Make keywords available at module level
wait_for_page_load = simple_keywords.wait_for_page_load
wait_for_success_message = simple_keywords.wait_for_success_message
wait_for_error_message = simple_keywords.wait_for_error_message
wait_for_text_to_appear = simple_keywords.wait_for_text_to_appear
verify_text_present = simple_keywords.verify_text_present
get_current_time = simple_keywords.get_current_time
take_screenshot = simple_keywords.take_screenshot
