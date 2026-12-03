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
      # Only a 404 response means "not logged in".
      # A 404 response will be nil, and no 2xx response can be nil, so that's all we need to check here.
      !session.nil?
    end

    def destroy
      succeeded = client.delete_request('/v1/sessions', cookies: {session_cookie_name => session_id})

      @session_info = nil

      return succeeded
    end

    private

    def session
      return @session_info if defined?(@session_info)

      # The return value of `client.get_request` may look different depending on the HTTP status of the response.
      # - 200 response: it's a Hash
      # - other 2xx response: it's true
      # - 404 response: it's nil
      #
      # The specification is that 200 -> logged in, 404 -> not logged in.
      @session_info = client.get_request('/v1/sessions', cookies: {session_cookie_name => session_id})
    end
  end
end
