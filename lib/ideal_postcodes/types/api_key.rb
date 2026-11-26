# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Key
    class ApiKey < Model
      # A list of available contexts for a key
      #
      # @return [Array<Types::AvailableContext>]
      def contexts
        read("contexts") { |v| v.map { |item| Types::AvailableContext.from_hash(item) } }
      end

      # Returns current context if it is in the list of available contexts for this key.
      #
      # @return [String]
      def context = @hash["context"]

      # Determines whether the key can be used by the requesting agent.
      #
      # @return [Boolean]
      def available = @hash["available"]
    end
  end
end
