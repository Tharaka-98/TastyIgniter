# -*- coding: utf-8 -*-
"""
Common keywords for TastyIgniter Robot Framework tests
"""

from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
import time

class CommonKeywords:
    """Common keywords for TastyIgniter testing"""

    def __init__(self):
        self.selenium = BuiltIn().get_library_instance('SeleniumLibrary')
        self.builtin = BuiltIn()

    @keyword
    def wait_for_element_and_click(self, locator, timeout=10):
        """Wait for element and click it"""
        try:
            self.selenium.wait_until_element_is_visible(locator, timeout=f"{timeout}s")
            self.selenium.click_element(locator)
            return True
        except Exception as e:
            self.builtin.log(f"Element {locator} not found within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_element_and_input(self, locator, text, timeout=10):
        """Wait for element and input text"""
        try:
            self.selenium.wait_until_element_is_visible(locator, timeout=f"{timeout}s")
            self.selenium.clear_element_text(locator)
            self.selenium.input_text(locator, text)
            return True
        except Exception as e:
            self.builtin.log(f"Element {locator} not found within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_element_visible(self, locator, timeout=10):
        """Wait for element to be visible"""
        try:
            self.selenium.wait_until_element_is_visible(locator, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Element {locator} not visible within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_text_to_appear(self, text, timeout=10):
        """Wait for text to appear on page"""
        try:
            self.selenium.wait_until_page_contains(text, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Text '{text}' not found within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def verify_text_present(self, text):
        """Verify text is present on page"""
        try:
            self.selenium.page_should_contain(text)
            return True
        except Exception as e:
            self.builtin.log(f"Text '{text}' not found on page: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_page_load(self, timeout=10):
        """Wait for page to load completely"""
        try:
            self.selenium.wait_until_page_contains_element("//body", timeout=f"{timeout}s")
            time.sleep(1)  # Additional wait for dynamic content
            return True
        except Exception as e:
            self.builtin.log(f"Page did not load within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def navigate_to_url(self, url):
        """Navigate to specified URL"""
        try:
            self.selenium.go_to(url)
            self.wait_for_page_load()
            return True
        except Exception as e:
            self.builtin.log(f"Failed to navigate to {url}: {str(e)}", "ERROR")
            return False

    @keyword
    def get_current_url(self):
        """Get current page URL"""
        try:
            return self.selenium.get_location()
        except Exception as e:
            self.builtin.log(f"Failed to get current URL: {str(e)}", "ERROR")
            return ""

    @keyword
    def get_page_title(self):
        """Get current page title"""
        try:
            return self.selenium.get_title()
        except Exception as e:
            self.builtin.log(f"Failed to get page title: {str(e)}", "ERROR")
            return ""

    @keyword
    def clear_and_input_text(self, locator, text):
        """Clear element and input text"""
        try:
            self.selenium.clear_element_text(locator)
            self.selenium.input_text(locator, text)
            return True
        except Exception as e:
            self.builtin.log(f"Failed to clear and input text to {locator}: {str(e)}", "ERROR")
            return False

    @keyword
    def select_dropdown_option(self, locator, option):
        """Select option from dropdown"""
        try:
            self.selenium.select_from_list_by_value(locator, option)
            return True
        except Exception as e:
            self.builtin.log(f"Failed to select option {option} from {locator}: {str(e)}", "ERROR")
            return False

    @keyword
    def take_screenshot(self, filename=None):
        """Take screenshot"""
        try:
            if filename:
                self.selenium.capture_page_screenshot(filename)
            else:
                self.selenium.capture_page_screenshot()
            return True
        except Exception as e:
            self.builtin.log(f"Failed to take screenshot: {str(e)}", "ERROR")
            return False

    @keyword
    def scroll_to_element(self, locator):
        """Scroll to element"""
        try:
            self.selenium.scroll_element_into_view(locator)
            return True
        except Exception as e:
            self.builtin.log(f"Failed to scroll to element {locator}: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_element_not_visible(self, locator, timeout=10):
        """Wait for element to not be visible"""
        try:
            self.selenium.wait_until_element_is_not_visible(locator, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Element {locator} still visible after {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def get_element_count(self, locator):
        """Get count of elements matching locator"""
        try:
            return self.selenium.get_element_count(locator)
        except Exception as e:
            self.builtin.log(f"Failed to get element count for {locator}: {str(e)}", "ERROR")
            return 0

    @keyword
    def get_element_attribute(self, locator, attribute):
        """Get element attribute value"""
        try:
            return self.selenium.get_element_attribute(locator, attribute)
        except Exception as e:
            self.builtin.log(f"Failed to get attribute {attribute} from {locator}: {str(e)}", "ERROR")
            return ""

    @keyword
    def execute_javascript(self, script):
        """Execute JavaScript"""
        try:
            return self.selenium.execute_javascript(script)
        except Exception as e:
            self.builtin.log(f"Failed to execute JavaScript: {str(e)}", "ERROR")
            return None

    # Robot Framework style keywords (with spaces)
    @keyword
    def wait_for_page_load(self, timeout=10):
        """Wait for page to load completely"""
        try:
            self.selenium.wait_until_page_contains_element("//body", timeout=f"{timeout}s")
            time.sleep(1)  # Additional wait for dynamic content
            return True
        except Exception as e:
            self.builtin.log(f"Page did not load within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_element_and_click(self, locator, timeout=10):
        """Wait for element and click it"""
        try:
            self.selenium.wait_until_element_is_visible(locator, timeout=f"{timeout}s")
            self.selenium.click_element(locator)
            return True
        except Exception as e:
            self.builtin.log(f"Element {locator} not found within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_element_and_input(self, locator, text, timeout=10):
        """Wait for element and input text"""
        try:
            self.selenium.wait_until_element_is_visible(locator, timeout=f"{timeout}s")
            self.selenium.clear_element_text(locator)
            self.selenium.input_text(locator, text)
            return True
        except Exception as e:
            self.builtin.log(f"Element {locator} not found within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_element_visible(self, locator, timeout=10):
        """Wait for element to be visible"""
        try:
            self.selenium.wait_until_element_is_visible(locator, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Element {locator} not visible within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def wait_for_text_to_appear(self, text, timeout=10):
        """Wait for text to appear on page"""
        try:
            self.selenium.wait_until_page_contains(text, timeout=f"{timeout}s")
            return True
        except Exception as e:
            self.builtin.log(f"Text '{text}' not found within {timeout} seconds: {str(e)}", "ERROR")
            return False

    @keyword
    def verify_text_present(self, text):
        """Verify text is present on page"""
        try:
            self.selenium.page_should_contain(text)
            return True
        except Exception as e:
            self.builtin.log(f"Text '{text}' not found on page: {str(e)}", "ERROR")
            return False

    @keyword
    def navigate_to_url(self, url):
        """Navigate to specified URL"""
        try:
            self.selenium.go_to(url)
            self.wait_for_page_load()
            return True
        except Exception as e:
            self.builtin.log(f"Failed to navigate to {url}: {str(e)}", "ERROR")
            return False

    @keyword
    def get_current_url(self):
        """Get current page URL"""
        try:
            return self.selenium.get_location()
        except Exception as e:
            self.builtin.log(f"Failed to get current URL: {str(e)}", "ERROR")
            return ""

    @keyword
    def clear_and_input_text(self, locator, text):
        """Clear element and input text"""
        try:
            self.selenium.clear_element_text(locator)
            self.selenium.input_text(locator, text)
            return True
        except Exception as e:
            self.builtin.log(f"Failed to clear and input text to {locator}: {str(e)}", "ERROR")
            return False

    @keyword
    def select_dropdown_option(self, locator, option):
        """Select option from dropdown"""
        try:
            self.selenium.select_from_list_by_value(locator, option)
            return True
        except Exception as e:
            self.builtin.log(f"Failed to select option {option} from {locator}: {str(e)}", "ERROR")
            return False
