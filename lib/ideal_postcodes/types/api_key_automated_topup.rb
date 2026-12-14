# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Automated Topup
    #
    # Automated top-up status
    class ApiKeyAutomatedTopup < Model
      # Indicates whether automated top-ups are enabled
      #
      # @return [Boolean]
      def enabled = @hash["enabled"]
    end
  end
end
