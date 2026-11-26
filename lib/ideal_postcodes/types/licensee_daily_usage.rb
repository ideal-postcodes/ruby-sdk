# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # LicenseeDaily
    class LicenseeDailyUsage < Model
      # The maximum number of lookups this licensee can perform in a day. `null` indicates the limit
      # is not active
      #
      # @return [Integer, nil]
      def limit = @hash["limit"]

      # The number of lookups performed by the licensee on the day represented by
      # `licensees.daily.updatedAt`
      #
      # @return [Integer]
      def count = @hash["count"]

      # The timestamp when the limit was last used.
      #
      # @return [String]
      def updatedAt = @hash["updatedAt"]

      alias updated_at updatedAt
    end
  end
end
