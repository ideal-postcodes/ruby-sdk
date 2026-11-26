# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Responses
    # Config Delete Response
    class DeleteConfigResponse < Model
      # @return [Types::DeletedConfig]
      def result = read("result") { |v| Types::DeletedConfig.from_hash(v) }

      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]
    end
  end
end
