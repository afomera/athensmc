module Users
  class RegistrationsController < Devise::RegistrationsController
    before_action :require_signups_enabled!, only: %i[new create]

    private

    def require_signups_enabled!
      return if signups_enabled?

      redirect_to new_user_session_path, alert: "Sign ups are currently closed."
    end
  end
end
