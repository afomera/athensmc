require "application_system_test_case"

module Users
  class SigningInTest < ApplicationSystemTestCase
    setup do
      visit root_url
      assert page.has_content?("Want a great gaming community?")
    end

    test "signing in from the home page" do
      click_on "Sign In"
      fill_in "user_email", with: "king601@test.athensmc.com"
      fill_in "user_password", with: "password"
      click_on "Log in"

      assert_text "Signed in successfully."
      # The user has been redirected back to the root_url
      assert page.has_content?("Want a great gaming community?")
    end

    test "signing out" do
      sign_in_through_form users(:admin)
      assert_text "Signed in successfully."

      click_on "king601"
      click_on "Sign out"

      assert_text "Signed out successfully."
      assert_link "Sign In"
    end

    test "unsuccessfully signing in from the home page" do
      click_on "Sign In"
      fill_in "user_email", with: "king601@test.athensmc.com"
      fill_in "user_password", with: "inconnect password"
      click_on "Log in"

      assert_text "Invalid email or password."
      assert_no_text "Signed in successfully."
      assert_not page.has_content?("Want a great gaming community?")
    end
  end
end
