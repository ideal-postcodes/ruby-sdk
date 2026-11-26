# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Key Usage
    class KeyUsageResult < Model
      # Start date in ISO 8601 format.
      #
      # @return [String]
      def start = @hash["start"]

      # End date in ISO 8601 format.
      #
      # @return [String]
      def end = @hash["end"]

      # Total of paid lookups performed in specified period.
      #
      # @return [Integer]
      def total = @hash["total"]

      # An array of objects representing number of paid lookups made on specific days, ordered by
      # date. Each object contains a `date` attribute, which represents the day and a `count`
      # attribute, which represents the number of paid lookups made on that day.
      #
      # @return [Array<Types::KeyUsageDay>]
      def dailyCount
        read("dailyCount") { |v| v.map { |item| Types::KeyUsageDay.from_hash(item) } }
      end

      alias daily_count dailyCount
    end
  end
end
