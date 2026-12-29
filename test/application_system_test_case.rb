require "test_helper"

# Capybara 3.40 clears storage for the origin "*" between tests, which current
# Chrome rejects as an invalid URL. Clear the browser's cookies instead.
module ChromeStorageReset
  def execute_cdp(command, **params)
    return super("Network.clearBrowserCookies") if command == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super
  end
end
Capybara::Selenium::Driver.prepend(Module.new do
  def browser
    super.tap do
      singleton_class.prepend(ChromeStorageReset) unless singleton_class.include?(ChromeStorageReset)
    end
  end
end)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [1_400, 1_400] do |options|
    # Chrome's "password found in a data breach" popup swallows all input after
    # signing in with a weak test password.
    options.add_preference("profile.password_manager_leak_detection", false)
  end

  def sign_in_through_form(user, password: "password")
    visit new_user_session_url
    fill_in "user_email", with: user.email
    fill_in "user_password", with: password
    click_on "Log in"
  end
end
