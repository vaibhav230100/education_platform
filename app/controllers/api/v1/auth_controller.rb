module Api
  module V1
    class AuthController < Api::BaseController
      skip_before_action :require_api_authentication, only: [:login]

      def login
        user = User.find_by(email: params[:email])

        if user&.authenticate(params[:password])
          token = user.generate_jwt_token
          render json: {
            token: token,
            user: {
              id: user.id,
              email: user.email,
              role: user.role
            }
          }, status: :ok
        else
          render json: { error: 'Invalid email or password' }, status: :unauthorized
        end
      end

      def me
        render json: {
          id: current_api_user.id,
          email: current_api_user.email,
          role: current_api_user.role,
          school_id: current_api_user.school_id
        }, status: :ok
      end
    end
  end
end
