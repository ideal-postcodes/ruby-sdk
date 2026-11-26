# frozen_string_literal: true

module IdealPostcodes
  # What the client hands a transport.
  Request = Data.define(:http_method, :url, :headers, :body)

  # What a transport returns. headers are lower-case names to values.
  Response = Data.define(:status, :headers, :body)

  # The default transport: Net::HTTP, TLS verified, one connection per request. Any
  # object with call(request) -> Response can stand in for it (transport: on the client).
  class HttpTransport
    # Every failure that means no answer came back.
    FAILURES = [
      IOError, EOFError, SocketError, SystemCallError, Timeout::Error,
      OpenSSL::SSL::SSLError, Net::ProtocolError
    ].freeze

    # @param timeout [Numeric] seconds allowed to connect, and again for each read and write
    def initialize(timeout: 30)
      @timeout = timeout
    end

    # @param request [Request]
    # @return [Response]
    # @raise [TransportError] when no response arrives
    def call(request)
      uri = URI(request.url)
      response = Net::HTTP.start(uri.host, uri.port, **options(uri)) do |http|
        http.request(build(request, uri))
      end
      convert(response)
    rescue *FAILURES => e
      raise TransportError, e.message
    end

    private

    def convert(response)
      Response.new(status: response.code.to_i, headers: response.each_header.to_h,
                   body: response.body.to_s)
    end

    def options(uri)
      {
        use_ssl: uri.scheme == "https",
        open_timeout: @timeout,
        read_timeout: @timeout,
        write_timeout: @timeout
      }
    end

    def build(request, uri)
      http = Net::HTTPGenericRequest.new(
        request.http_method, !request.body.nil?, true, uri.request_uri, request.headers
      )
      http.body = request.body
      http
    end
  end
end
