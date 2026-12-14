# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Email Object
    class Email < Model
      # `not_deliverable` when the address was found not to accept email, otherwise `deliverable`.
      # Agrees with `deliverable`
      #
      # @return [String]
      def result = @hash["result"]

      # Returns `true` if the email can be delivered
      #
      # @return [Boolean]
      def deliverable = @hash["deliverable"]

      # Returns `true` if email comes from a disposable email service like temp-mail
      #
      # @return [Boolean]
      def disposable = @hash["disposable"]

      # Returns `true` if the email originates from a free service like Outlook or Gmail.
      #
      # @return [Boolean]
      def free = @hash["free"]

      # Returns `true` if the address belongs to a role rather than a person, such as `admin`,
      # `support` or `postmaster`
      #
      # @return [Boolean]
      def role = @hash["role"]

      # Returns `true` if this domain accepts all emails regardless of username
      #
      # @return [Boolean]
      def catchall = @hash["catchall"]

      # Returns an array of suggested email addresses if the email address is not deliverable. The
      # suggested emails are not validated.
      #
      # @return [Array<String>]
      def suggestions = read_list("suggestions")
    end
  end
end
