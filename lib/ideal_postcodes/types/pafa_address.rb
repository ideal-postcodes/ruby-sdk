# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # PAF Alias Address
    #
    # The Royal Mail PAF record backing a `pafa` address, with the alias applied. Alias data holds
    # alternative address details the public uses when addressing mail, which are not required for
    # delivery.
    #
    # This is the parent delivery point, not the alias row: the alias text replaces the building
    # name, organisation name or department name, so those three fields carry the alias and the rest
    # is the parent PAF record. The alias row's own columns (`alias_text`, `category`, `currency`)
    # are not yet returned. `id` is the parent UDPRN plus a hash of the alias text, since a delivery
    # point can carry several aliases.
    class PafaAddress < Model
      # @return [String]
      def dataset = @hash["dataset"]

      # Postcode, space separated
      #
      # @return [String]
      def postcode = @hash["postcode"]

      # Royal Mail post town, title cased
      #
      # @return [String]
      def post_town = @hash["post_town"]

      # Dependant locality. Empty string when not present
      #
      # @return [String]
      def dependant_locality = @hash["dependant_locality"]

      # Double dependant locality. Empty string when not present
      #
      # @return [String]
      def double_dependant_locality = @hash["double_dependant_locality"]

      # Street name
      #
      # @return [String]
      def thoroughfare = @hash["thoroughfare"]

      # Dependant street name. Empty string when not present
      #
      # @return [String]
      def dependant_thoroughfare = @hash["dependant_thoroughfare"]

      # Building number. Empty string when not present, or when PAF merges it into the building name
      #
      # @return [String]
      def building_number = @hash["building_number"]

      # Building name. Empty string when not present
      #
      # @return [String]
      def building_name = @hash["building_name"]

      # Sub building name. Empty string when not present
      #
      # @return [String]
      def sub_building_name = @hash["sub_building_name"]

      # Department name within an organisation. Empty string when not present
      #
      # @return [String]
      def department_name = @hash["department_name"]

      # Organisation name. Empty string when not present
      #
      # @return [String]
      def organisation_name = @hash["organisation_name"]

      # Unique Delivery Point Reference Number
      #
      # @return [Integer]
      def udprn = @hash["udprn"]

      # Postcode type.
      #
      # @return [String]
      def postcode_type = @hash["postcode_type"]

      # Small user organisation indicator. `Y` where the small user postcode is held by an
      # organisation
      #
      # @return [String]
      def su_organisation_indicator = @hash["su_organisation_indicator"]

      # Royal Mail delivery point suffix
      #
      # @return [String]
      def delivery_point_suffix = @hash["delivery_point_suffix"]

      # PO Box number. Empty string when not present
      #
      # @return [String]
      def po_box = @hash["po_box"]
    end
  end
end
