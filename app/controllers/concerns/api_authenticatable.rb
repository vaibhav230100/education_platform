module ApiAuthenticatable
  extend ActiveSupport::Concern

  private

  def current_api_user
    @current_api_user ||= authenticate_api_token
  end

  def authenticate_api_token
    token = extract_token_from_header
    return nil unless token

    User.from_jwt_token(token)
  end

  def extract_token_from_header
    auth_header = request.headers["Authorization"]
    return nil unless auth_header&.start_with?("Bearer ")

    auth_header.split(" ").last
  end

  def require_api_authentication
    render json: { error: "Unauthorized" }, status: :unauthorized unless current_api_user
  end

  def require_api_admin
    require_api_authentication
    unless current_api_user&.admin?
      render json: { error: "Access denied. Admin only." }, status: :forbidden
    end
  end

  def require_api_school_admin
    require_api_authentication
    unless current_api_user&.school_admin?
      render json: { error: "Access denied. School admin only." }, status: :forbidden
    end
  end

  def require_api_student
    require_api_authentication
    unless current_api_user&.student?
      render json: { error: "Access denied. Student only." }, status: :forbidden
    end
  end
end
