# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Config Response
    class ConfigResponse < Model
      # Config Object
      #
      # @return [Types::Config]
      def result = read("result") { |v| Types::Config.from_hash(v) }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]
    end
  end
end
