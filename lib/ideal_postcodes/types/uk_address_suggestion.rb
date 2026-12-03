# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # UK Address Suggestion
    #
    # Represents a possible address given an autocomplete query.
    #
    # UK Address Suggestions will return a UDPRN attribute if it references a deliverable endpoint
    # found on Royal Mail's Postcode Address File dataset.
    #
    # UK Address Suggestions will return a UMPRN if it references a multiple occupancy premise found
    # on Royal Mail's Multiple Residence dataset.
    class UkAddressSuggestion < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Address suggestion for a given query.
      #
      # @return [String]
      def suggestion = @hash["suggestion"]

      # UDPRN stands for 'Unique Delivery Point Reference Number'. Royal Mail assigns a unique UDPRN
      # code for each premise on PAF. Simple, unique reference number for each Delivery Point.
      # Unlikely to be reused when an address expires.
      #
      # @return [Integer]
      def udprn = @hash["udprn"]

      # Optionally returned field, representing the UMPRN of a Multiple Residence household
      #
      # @return [Integer, nil]
      def umprn = @hash["umprn"]

      # URLs
      #
      # @return [Types::UkAddressSuggestionUrls]
      def urls = read("urls") { |v| Types::UkAddressSuggestionUrls.from_hash(v) }
    end
  end
end
