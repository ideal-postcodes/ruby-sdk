# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Email Verification Response
    class EmailResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # @return [Types::Email, Types::UnknownEmail]
      def result = read("result") { |v| hydrate_result(v) }

      private

      def hydrate_result(value)
        Union.hydrate(
          value,
          [
            [Types::UnknownEmail, { "result" => ["unknown"] }, []]
          ],
          Types::Email
        )
      end
    end
  end
end
