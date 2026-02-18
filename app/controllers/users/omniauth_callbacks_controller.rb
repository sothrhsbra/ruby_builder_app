class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController

  def google_oauth2
    handle_auth("Google")
  end

  def facebook
    handle_auth("Facebook")
  end

  private

  def handle_auth(kind)
    auth = request.env["omniauth.auth"]

    @user = User.where(provider: auth.provider, uid: auth.uid).first

    unless @user
      @user = User.create!(
        name: auth.info.name,
        email: auth.info.email,
        password: Devise.friendly_token[0, 20],
        provider: auth.provider,
        uid: auth.uid
      )
    end

    if @user.persisted?
      sign_in_and_redirect @user, event: :authentication
    else
      redirect_to root_path, alert: "Σφάλμα σύνδεσης μέσω #{kind}"
    end
  end
end
