require "test_helper"

module Users
  class RegistrationsControllerTest < ActionDispatch::IntegrationTest
    setup do
      @signups_enabled_was = ENV["SIGNUPS_ENABLED"]
      ENV.delete("SIGNUPS_ENABLED")
    end

    teardown { ENV["SIGNUPS_ENABLED"] = @signups_enabled_was }

    test "sign up is closed when SIGNUPS_ENABLED is unset, blank or false" do
      [nil, "", "false", "0"].each do |value|
        ENV["SIGNUPS_ENABLED"] = value

        get new_user_registration_path
        assert_redirected_to new_user_session_path

        assert_no_difference("User.count") { sign_up }
        assert_redirected_to new_user_session_path
      end
    end

    test "sign up works when SIGNUPS_ENABLED is set" do
      ENV["SIGNUPS_ENABLED"] = "true"

      get new_user_registration_path
      assert_response :success

      assert_difference("User.count", 1) { sign_up }
    end

    test "sign up links only show when sign ups are enabled" do
      [root_path, new_user_session_path].each do |path|
        ENV.delete("SIGNUPS_ENABLED")
        get path
        assert_response :success
        assert_select "a[href=?]", new_user_registration_path, count: 0

        ENV["SIGNUPS_ENABLED"] = "true"
        get path
        assert_select "a[href=?]", new_user_registration_path
      end
    end

    test "existing users can still edit their account when sign ups are closed" do
      sign_in users(:one)
      get edit_user_registration_path
      assert_response :success
    end

    private

    def sign_up
      post user_registration_path, params: {
        user: {
          username: "newplayer",
          email: "newplayer@test.athensmc.com",
          password: "password",
          password_confirmation: "password"
        }
      }
    end
  end
end
