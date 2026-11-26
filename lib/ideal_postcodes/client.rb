# frozen_string_literal: true

module IdealPostcodes
  # The Ideal Postcodes API client: one method per operation (Operations), plus lookup.
  #
  # @example
  #   client = IdealPostcodes::Client.new(api_key: "ak_test")
  #   client.postcodes("BR8 7RE").result.first.line_1
  class Client < BaseClient
    include Operations

    # The result of #lookup. found is false for an unknown postcode, with the API's
    # closest matching postcodes in suggestions.
    PostcodeLookup = Data.define(:found, :addresses, :suggestions, :total) do
      alias_method :found?, :found
    end

    # The addresses at a postcode. An unknown postcode returns no addresses and the
    # API's suggestions instead of raising; other errors still raise.
    #
    # @param postcode [String]
    # @param ** keyword arguments for #postcodes, such as filter: or page:
    # @return [PostcodeLookup]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/postcode-lookup
    def lookup(postcode, **)
      response = postcodes(postcode, **)
      PostcodeLookup.new(found: true, addresses: response.result, suggestions: [],
                         total: response.total)
    rescue ApiError => e
      raise unless e.code == 4040

      PostcodeLookup.new(found: false, addresses: [], suggestions: suggestions(e.body), total: 0)
    end

    private

    def suggestions(body)
      list = body.is_a?(Hash) ? body["suggestions"] : nil
      list.is_a?(Array) ? list.grep(String) : []
    end
  end
end
