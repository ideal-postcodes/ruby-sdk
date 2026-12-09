# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Notifications
    class ApiKeyNotifications < Model
      # A list of email addresses designated by you to receive notifications about this key.
      #
      # @return [Array<String>]
      def emails = read_list("emails")

      # Indicates whether email notifications are enabled.
      #
      # @return [Boolean]
      def enabled = @hash["enabled"]

      # Balance threshold that triggers a reminder email. null means disabled.
      #
      # @return [Integer, nil]
      def balance_threshold = @hash["balance_threshold"]

      # Send notice when balance hits zero.
      #
      # @return [Boolean]
      def no_balance = @hash["no_balance"]

      # Send notice when rate limit is reached.
      #
      # @return [Boolean]
      def limit_reached = @hash["limit_reached"]
    end
  end
end
