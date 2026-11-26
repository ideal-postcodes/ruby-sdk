# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Address Cleanse Response
    class CleanseResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # @return [Types::GbrCleanseMatch, Types::GbrCleanseNoMatch]
      def result = read("result") { |v| hydrate_result(v) }

      private

      def hydrate_result(value)
        Union.hydrate(
          value,
          [
            [Types::GbrCleanseNoMatch, { "match" => [nil] }, []]
          ],
          Types::GbrCleanseMatch
        )
      end
    end
  end
end
