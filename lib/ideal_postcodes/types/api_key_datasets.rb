# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # API Key Dataset Availability
    #
    # Indicates which datasets are available and added by default to the address responses
    class ApiKeyDatasets < Model
      # UK Main Address File (Postcode Address File)
      #
      # @return [Boolean]
      def paf = @hash["paf"]

      # UK Property Alias dataset
      #
      # @return [Boolean]
      def pafa = @hash["pafa"]

      # UK Welsh Language Dataset
      #
      # @return [Boolean]
      def pafw = @hash["pafw"]

      # UK Multiple Residence Dataset
      #
      # @return [Boolean]
      def mr = @hash["mr"]

      # UK Not Yet Built Dataset
      #
      # @return [Boolean]
      def nyb = @hash["nyb"]

      # UK AddressBase dataset
      #
      # @return [Boolean]
      def ab = @hash["ab"]

      # UK AddressBase Premium dataset
      #
      # @return [Boolean, nil]
      def abp = @hash["abp"]

      # Northern Ireland Pointer Dataset
      #
      # @return [Boolean]
      def nip = @hash["nip"]

      # US Address Dataset
      #
      # @return [Boolean]
      def usps = @hash["usps"]

      # Republic of Ireland: Eircode Address Database
      #
      # @return [Boolean]
      def ecad = @hash["ecad"]

      # Republic of Ireland: Eircode Address File
      #
      # @return [Boolean]
      def ecaf = @hash["ecaf"]

      # Australia: Geocoded National Address File
      #
      # @return [Boolean]
      def gnaf = @hash["gnaf"]

      # Asia Pacific Address File
      #
      # @return [Boolean]
      def hereap = @hash["hereap"]

      # Hong Kong Address File
      #
      # @return [Boolean]
      def herehk = @hash["herehk"]

      # India Address File
      #
      # @return [Boolean]
      def herei = @hash["herei"]

      # Macau Address File
      #
      # @return [Boolean]
      def herem = @hash["herem"]

      # Middle East and Africa Address File
      #
      # @return [Boolean]
      def heremea = @hash["heremea"]

      # Middle East and Africa Standalone Intermediate Maps Address File
      #
      # @return [Boolean]
      def heremeas = @hash["heremeas"]

      # North America Address File
      #
      # @return [Boolean]
      def herena = @hash["herena"]

      # Oceania Address File
      #
      # @return [Boolean]
      def hereo = @hash["hereo"]

      # South America Address File
      #
      # @return [Boolean]
      def heresa = @hash["heresa"]

      # Taiwan Address File
      #
      # @return [Boolean]
      def heret = @hash["heret"]

      # Eastern Europe Address File
      #
      # @return [Boolean]
      def hereee = @hash["hereee"]

      # Western Europe Address File
      #
      # @return [Boolean]
      def herewe = @hash["herewe"]

      # Phone validation is enabled
      #
      # @return [Boolean]
      def phone = @hash["phone"]

      # Email validation is enabled
      #
      # @return [Boolean]
      def email = @hash["email"]

      # Netherlands: Kadaster BAG 2.0 Address File
      #
      # @return [Boolean]
      def kadaster = @hash["kadaster"]

      # Norway: Kartverket Address File
      #
      # @return [Boolean]
      def kartverket = @hash["kartverket"]

      # South Korea: MOIS Address File
      #
      # @return [Boolean]
      def mois = @hash["mois"]

      # Denmark: Danmarks Adresseregister (DAR)
      #
      # @return [Boolean]
      def sdfi = @hash["sdfi"]

      # Canada: Statistics Canada National Address Register
      #
      # @return [Boolean]
      def cannar = @hash["cannar"]

      # Belgium: FOD BOSA Address File
      #
      # @return [Boolean]
      def fodbosa = @hash["fodbosa"]

      # Japan: UPU Address File
      #
      # @return [Boolean]
      def upujp = @hash["upujp"]

      # Austria: BEV Address File
      #
      # @return [Boolean]
      def bev = @hash["bev"]

      # France: BAN (Base Adresse Nationale)
      #
      # @return [Boolean]
      def ban = @hash["ban"]

      # Switzerland and Liechtenstein: Swisstopo Address File
      #
      # @return [Boolean]
      def swt = @hash["swt"]

      # UK GBR Cleanse
      #
      # @return [Boolean]
      def gbrcleanse = @hash["gbrcleanse"]

      # US CASS Cleanse
      #
      # @return [Boolean]
      def uspscleanse = @hash["uspscleanse"]

      # Canada: address validation against Canada Post data
      #
      # @return [Boolean]
      def serp = @hash["serp"]
    end
  end
end
