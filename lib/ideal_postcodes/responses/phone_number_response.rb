# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Phone Number Verification Response
    class PhoneNumberResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # @return [Types::PhoneNumber, Types::InvalidPhoneNumber]
      def result = read("result") { |v| hydrate_result(v) }

      private

      def hydrate_result(value)
        Union.hydrate(
          value,
          [
            [Types::InvalidPhoneNumber, { "valid" => [false] }, []]
          ],
          Types::PhoneNumber
        )
      end
    end
  end
end
