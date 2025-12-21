module ApiAuthenticationHelpers
  def api_auth_headers(user)
    token = user.generate_jwt_token
    { 'Authorization' => "Bearer #{token}" }
  end

  def api_authenticate(user)
    headers = api_auth_headers(user)
    request.headers.merge!(headers) if defined?(request)
    headers
  end
end

RSpec.configure do |config|
  config.include ApiAuthenticationHelpers, type: :request
end
