module CampactUserService
  class Session
    attr_reader :client, :session_cookie_name, :session_id

    def initialize(client, session_id, session_cookie_name)
      @client = client
      @session_id = session_id
      @session_cookie_name = session_cookie_name
    end

    def account_id
      logged_in? ? session["account_id"] : nil
    end

    def logged_in?
      !session.nil?
    end

    def has_soft_login_session?
      session["permission_level"] == 'limited'
    end

    def has_hard_login_session?
      session["permission_level"] == 'full'
    end

    def destroy
      client.delete_request('/v1/sessions', cookies: {session_cookie_name => session_id})
    end

    private

    def session
      # Will be a hash if the response status was 200, nil if it was 404
      @session_info ||= client.get_request('/v1/sessions', cookies: {session_cookie_name => session_id})
    end
  end
end
