# frozen_string_literal: true

module IdealPostcodes
  # Construction, credentials and the request every generated operation makes. Client
  # subclasses it and includes Operations.
  class BaseClient
    DEFAULT_BASE_URL = "https://api.ideal-postcodes.co.uk/v1"

    # @param api_key [String] the API Key, for lookups
    # @param management_key [String, nil] the Management Key, for key and licensee administration
    # @param base_url [String]
    # @param timeout [Numeric] seconds allowed to connect, and again for each read and write
    # @param user_agent [String, nil] your application's identifier, sent before the SDK's own
    # @param transport [#call, nil] replaces Net::HTTP: takes a Request, returns a Response
    def initialize(api_key:, management_key: nil, base_url: DEFAULT_BASE_URL, timeout: 30,
                   user_agent: nil, transport: nil)
      @api_key = api_key
      @management_key = management_key
      @base_url = base_url.delete_suffix("/")
      @user_agent = [user_agent&.strip, "ideal-postcodes-ruby-sdk/#{VERSION} ruby/#{RUBY_VERSION}"]
                    .reject { |part| part.nil? || part.empty? }.join(" ")
      @transport = transport || HttpTransport.new(timeout: timeout)
    end

    def inspect
      "#<#{self.class.name} #{@base_url}>"
    end

    private

    # A JSON operation returns response.from_hash of the body; a CSV one the text.
    def request(method, template, auth, path: {}, query: {}, body: nil, response: nil)
      headers = request_headers(auth, response)
      payload = nil
      unless body.nil?
        headers["Content-Type"] = "application/json"
        payload = JSON.generate(body.compact)
      end
      result = @transport.call(Request.new(http_method: method, url: url(template, path, query),
                                           headers: headers, body: payload))
      raise ApiError.from_response(result) if result.status >= 400

      response ? response.from_hash(decode(result)) : result.body
    end

    def request_headers(auth, response)
      headers = {
        "Accept" => response ? "application/json" : "text/csv",
        "User-Agent" => @user_agent
      }
      token = credential(auth)
      headers["Authorization"] = "Bearer #{token}" if token
      headers
    end

    def credential(auth)
      case auth
      when :api_key then @api_key
      when :management_key then @management_key || raise(MissingManagementKeyError)
      end
    end

    def url(template, path, query)
      url = @base_url + template.gsub(/\{([^}]+)\}/) { escape(path.fetch(Regexp.last_match(1))) }
      pairs = query.filter_map { |name, value| [name, query_value(value)] unless value.nil? }
      pairs.empty? ? url : "#{url}?#{URI.encode_www_form(pairs)}"
    end

    # An array is sent comma-joined, the form the API reads.
    def query_value(value)
      value.is_a?(Array) ? value.join(",") : value.to_s
    end

    # Percent-encodes everything but RFC 3986 unreserved characters.
    def escape(value)
      value.to_s.b.gsub(/[^A-Za-z0-9\-._~]/) { |c| format("%%%02X", c.ord) }
    end

    def decode(result)
      decoded = JSON.parse(result.body, freeze: true)
      raise UnserializableResponseError, result unless decoded.is_a?(Hash)

      decoded
    rescue JSON::ParserError
      raise UnserializableResponseError, result
    end
  end
end
