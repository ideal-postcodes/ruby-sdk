# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Unknown Email Object
    class UnknownEmail < Model
      # `unknown`: the address could not be checked. Every other field is null and `suggestions` is
      # empty
      #
      # @return [String]
      def result = @hash["result"]

      # Deliverability is not known
      #
      # @return [nil]
      def deliverable = @hash["deliverable"]

      # Disposability is not known
      #
      # @return [nil]
      def disposable = @hash["disposable"]

      # Free email provider is not known
      #
      # @return [nil]
      def free = @hash["free"]

      # Role is not known
      #
      # @return [nil]
      def role = @hash["role"]

      # Catch-all status is not known
      #
      # @return [nil]
      def catchall = @hash["catchall"]

      # Suggestions will be empty
      #
      # @return [Array<String>]
      def suggestions = read_list("suggestions")
    end
  end
end
