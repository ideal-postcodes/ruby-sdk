# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # LicenseesResponseResult
    #
    # List of licensees
    class LicenseesResult < Model
      # @return [Array<Types::Licensee>]
      def licensees = read("licensees") { |v| v.map { |item| Types::Licensee.from_hash(item) } }

      # Returns true if there are more licensees listed after the maximum number of results as
      # implied by `limit`
      #
      # @return [Boolean]
      def hasMore = @hash["hasMore"]

      alias has_more hasMore
    end
  end
end
