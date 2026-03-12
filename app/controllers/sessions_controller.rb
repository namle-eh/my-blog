class SessionsController < Devise::SessionsController
  respond_to :json

  private
  # override to customize the response after sign in
  def respond_with(resource, _opts = {})
    render json: { user: resource }, status: :ok
  end

  def respond_to_on_destroy
    render json: { message: "Logged out" }, status: :ok
  end
end
