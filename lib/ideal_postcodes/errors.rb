# frozen_string_literal: true

module IdealPostcodes
  # The base of every error the SDK raises.
  class Error < StandardError; end

  # The API answered with an error status. code and message come from the
  # response body when it has them.
  class ApiError < Error
    # @return [Integer] the HTTP status
    attr_reader :status
    # @return [Integer, nil] the API's own error code, such as 4040
    attr_reader :code
    # @return [Hash{String => Object}, String] the decoded body, or the raw text when it is not JSON
    attr_reader :body

    # @param response [Response]
    # @return [ApiError]
    def self.from_response(response)
      body = begin
        decoded = JSON.parse(response.body)
        decoded.is_a?(Hash) ? decoded : response.body
      rescue JSON::ParserError
        response.body
      end
      new(response.status, body)
    end

    def initialize(status, body)
      @status = status
      @body = body
      fields = body.is_a?(Hash) ? body : {}
      @code = fields["code"].is_a?(Integer) ? fields["code"] : nil
      message = fields["message"]
      super(message.is_a?(String) && !message.empty? ? message : "HTTP #{status}")
    end
  end

  # The request never got an answer: DNS, connection, TLS or timeout. #cause holds the original.
  class TransportError < Error; end

  # A successful response whose body is not a JSON object.
  class UnserializableResponseError < Error
    # @return [Response]
    attr_reader :response

    def initialize(response)
      @response = response
      super("Expected a JSON object from the API (HTTP #{response.status})")
    end
  end

  # A Management Key operation was called on a client built without management_key:.
  class MissingManagementKeyError < Error
    def initialize(message = "This operation needs a Management Key: pass management_key: to the client")
      super
    end
  end
end
