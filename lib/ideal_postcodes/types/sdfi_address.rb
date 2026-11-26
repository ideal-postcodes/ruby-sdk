# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # Denmark SDFI Address
    #
    # An address from Danmarks Adresseregister (DAR), the official Danish address register
    # maintained by the municipalities and distributed by Styrelsen for Dataforsyning og
    # Infrastruktur (SDFI).
    #
    # Covers both access addresses (`adgangsadresser`, a building entrance) and unit addresses
    # (`adresser`, a flat or office within a building). Access addresses carry no floor, door, `kvh`
    # or `adgangsadresse_*` values, which the API returns as empty strings.
    #
    # Field names follow the Danish source. Fields the source spells with ASCII substitutions
    # (`aendret`, `dor`) are returned with their Danish characters (`ændret`, `dør`).
    class SdfiAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # @return [String]
      def dataset = @hash["dataset"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # 3 letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # 2 letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      # House number uniquely identifying the address along the street. Same value as `husnr`.
      #
      # @return [String]
      def address = @hash["address"]

      # First address line: street name and house number, followed by floor and door for a unit
      # address.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line: the supplementary city name (`supplerendebynavn`) where present.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # The latitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def latitude = @hash["latitude"]

      # The longitude of the address or postcode (WGS84).
      #
      # @return [String, Float]
      def longitude = @hash["longitude"]

      # Unique address identifier assigned by the data supplier.
      #
      # @return [String]
      def adresse_id = @hash["adresse_id"]

      # Unique composite key for the address, containing codes for the municipality, road section,
      # house number, floor and door.
      #
      # @return [String]
      def kvhx = @hash["kvhx"]

      # Composite key for the address, containing codes for the municipality, road section and house
      # number.
      #
      # @return [String]
      def kvh = @hash["kvh"]

      # Indicates whether the address is an access address.
      #
      # @return [Boolean]
      def adgangsadresse = @hash["adgangsadresse"]

      # `1` = final address, `3` = provisional address.
      #
      # @return [String]
      def status = @hash["status"]

      # Status of the address indicated by the status code in Danmarks Adresseregister (DAR): `2` =
      # provisional, `3` = valid, `4` = retired, `5` = suspended.
      #
      # @return [String]
      def darstatus = @hash["darstatus"]

      # Date and time of address creation in Danmarks Adresseregister (DAR).
      #
      # @return [String]
      def oprettet = @hash["oprettet"]

      # Date and time of the last change to the address in Danmarks Adresseregister (DAR).
      #
      # @return [String]
      def ændret = @hash["ændret"]

      # Date and time at which the address became valid.
      #
      # @return [String]
      def ikrafttrædelse = @hash["ikrafttrædelse"]

      # Date and time from which the address is retired or suspended (may be in the future).
      #
      # @return [String]
      def nedlagt = @hash["nedlagt"]

      # Four digit street identifier.
      #
      # @return [String]
      def vejkode = @hash["vejkode"]

      # Street name.
      #
      # @return [String]
      def vejnavn = @hash["vejnavn"]

      # A possibly shortened version of the street name of no more than 20 characters, used where
      # there is no space for the full street name.
      #
      # @return [String]
      def adresseringsvejnavn = @hash["adresseringsvejnavn"]

      # House number.
      #
      # @return [String]
      def husnr = @hash["husnr"]

      # Floor designation.
      #
      # @return [String]
      def etage = @hash["etage"]

      # Door designation.
      #
      # @return [String]
      def dør = @hash["dør"]

      # Unique identifier in Danmarks Administrative Geografiske Inddeling (DAGI) of the
      # supplementary town or city name.
      #
      # @return [String]
      def supplerendebynavn_dagi_id = @hash["supplerendebynavn_dagi_id"]

      # Supplementary city name.
      #
      # @return [String]
      def supplerendebynavn = @hash["supplerendebynavn"]

      # Postal code.
      #
      # @return [String]
      def postnr = @hash["postnr"]

      # The city or district name associated with the postal code.
      #
      # @return [String]
      def postnrnavn = @hash["postnrnavn"]

      # Bulk recipient postal code (company postal code) which is associated with the address.
      #
      # @return [String]
      def stormodtagerpostnr = @hash["stormodtagerpostnr"]

      # The city or district name associated with the bulk recipient postal code.
      #
      # @return [String]
      def stormodtagerpostnrnavn = @hash["stormodtagerpostnrnavn"]

      # Full text of postal address.
      #
      # @return [String]
      def betegnelse = @hash["betegnelse"]

      # Date and time of the last change to the address point.
      #
      # @return [String]
      def adressepunktændringsdato = @hash["adressepunktændringsdato"]

      # Easting coordinate for the address in the ETRS89 system.
      #
      # @return [String]
      def etrs89koordinat_øst = @hash["etrs89koordinat_øst"]

      # Northing coordinate for the address in the ETRS89 system.
      #
      # @return [String]
      def etrs89koordinat_nord = @hash["etrs89koordinat_nord"]

      # Latitude of the address in the WGS84 system.
      #
      # @return [String, Float]
      def wgs84koordinat_bredde = @hash["wgs84koordinat_bredde"]

      # Longitude of the address in the WGS84 system.
      #
      # @return [String, Float]
      def wgs84koordinat_længde = @hash["wgs84koordinat_længde"]

      # Height in metres from the mean water level in the seas on Denmark's coasts to ground level
      # at the address, calculated according to the Danish Vertical Reference 1990 (DVR90).
      #
      # @return [String]
      def højde = @hash["højde"]

      # Code indicating the accuracy of the address point. `A` = accurate to within 2 metres, `B` =
      # accurate to within 100 metres, `U` = no address point.
      #
      # @return [String]
      def nøjagtighed = @hash["nøjagtighed"]

      # Code indicating the source of the address point.
      #
      # @return [String]
      def kilde = @hash["kilde"]

      # Technical classification code for the location of an address point.
      #
      # @return [String]
      def tekniskstandard = @hash["tekniskstandard"]

      # Orientation for an address in gons, where a full circle is divided into 400 gons.
      #
      # @return [String]
      def tekstretning = @hash["tekstretning"]

      # Identifier of the 100m cell in which the address is located in Det Danske Kvadratnet (DDKN).
      #
      # @return [String]
      def ddkn_m100 = @hash["ddkn_m100"]

      # Identifier of the 1km cell in which the address is located in Det Danske Kvadratnet (DDKN).
      #
      # @return [String]
      def ddkn_km1 = @hash["ddkn_km1"]

      # Identifier of the 10km cell in which the address is located in Det Danske Kvadratnet (DDKN).
      #
      # @return [String]
      def ddkn_km10 = @hash["ddkn_km10"]

      # Four digit identifier of the municipality in which the address is located.
      #
      # @return [String]
      def kommunekode = @hash["kommunekode"]

      # Name of the municipality in which the address is located.
      #
      # @return [String]
      def kommunenavn = @hash["kommunenavn"]

      # NUTS 3 code of the province in which the address is located.
      #
      # @return [String]
      def landsdelsnuts3 = @hash["landsdelsnuts3"]

      # Name of the province in which the address is located.
      #
      # @return [String]
      def landsdelsnavn = @hash["landsdelsnavn"]

      # Four digit identifier of the region in which the address is located.
      #
      # @return [String]
      def regionskode = @hash["regionskode"]

      # Name of the region in which the address is located.
      #
      # @return [String]
      def regionsnavn = @hash["regionsnavn"]

      # Identifier of the polling district in which the address is located.
      #
      # @return [String]
      def afstemningsområdenummer = @hash["afstemningsområdenummer"]

      # Unique name of the polling district in which the address is located.
      #
      # @return [String]
      def afstemningsområdenavn = @hash["afstemningsområdenavn"]

      # Identifier of the parish council polling district in which the address is located.
      #
      # @return [String]
      def menighedsrådsafstemningsområdenummer = @hash["menighedsrådsafstemningsområdenummer"]

      # Name of the parish council polling district in which the address is located.
      #
      # @return [String]
      def menighedsrådsafstemningsområdenavn = @hash["menighedsrådsafstemningsområdenavn"]

      # Identifier of the local electoral district in which the address is located.
      #
      # @return [String]
      def opstillingskredskode = @hash["opstillingskredskode"]

      # Name of the local electoral district in which the address is located.
      #
      # @return [String]
      def opstillingskredsnavn = @hash["opstillingskredsnavn"]

      # Identifier of the regional electoral district in which the address is located.
      #
      # @return [String]
      def storkredsnummer = @hash["storkredsnummer"]

      # Name of the regional electoral district in which the address is located.
      #
      # @return [String]
      def storkredsnavn = @hash["storkredsnavn"]

      # Letter identifier of the national electoral district in which the address is located: `A`,
      # `B` or `C`.
      #
      # @return [String]
      def valglandsdelsbogstav = @hash["valglandsdelsbogstav"]

      # Name of the national electoral district in which the address is located.
      #
      # @return [String]
      def valglandsdelsnavn = @hash["valglandsdelsnavn"]

      # Identifier of the parish in which the address is located.
      #
      # @return [String]
      def sognekode = @hash["sognekode"]

      # Name of the parish in which the address is located.
      #
      # @return [String]
      def sognenavn = @hash["sognenavn"]

      # Identifier of the police district in which the address is located.
      #
      # @return [String]
      def politikredskode = @hash["politikredskode"]

      # Name of the police district in which the address is located.
      #
      # @return [String]
      def politikredsnavn = @hash["politikredsnavn"]

      # Four digit identifier of the judicial district in which the address is located.
      #
      # @return [String]
      def retskredskode = @hash["retskredskode"]

      # Name of the judicial district in which the address is located.
      #
      # @return [String]
      def retskredsnavn = @hash["retskredsnavn"]

      # Identifier of a cadastral unit with a single owner.
      #
      # @return [String]
      def jordstykke_ejerlavkode = @hash["jordstykke_ejerlavkode"]

      # Name of a cadastral unit with a single owner.
      #
      # @return [String]
      def jordstykke_ejerlavnavn = @hash["jordstykke_ejerlavnavn"]

      # Cadastre identifier for the plot of land on which the address is located, consisting of up
      # to 7 characters.
      #
      # @return [String]
      def jordstykke_matrikelnr = @hash["jordstykke_matrikelnr"]

      # Identifier for the property from the Ejendomsstamregisteret (ESR) property register,
      # corresponding to the plot of land associated with the address, consisting of up to 7
      # characters.
      #
      # @return [String]
      def jordstykke_esrejendomsnr = @hash["jordstykke_esrejendomsnr"]

      # Identifier of a cadastral unit with a single owner (deprecated).
      #
      # @return [String]
      def ejerlavkode = @hash["ejerlavkode"]

      # Name of a cadastral unit with a single owner (deprecated).
      #
      # @return [String]
      def ejerlavnavn = @hash["ejerlavnavn"]

      # Cadastre identifier for the plot of land on which the address is located, consisting of up
      # to 7 characters.
      #
      # @return [String]
      def matrikelnr = @hash["matrikelnr"]

      # Identifier for the property from the Ejendomsstamregisteret (ESR) property register,
      # corresponding to the plot of land associated with the address, consisting of up to 7
      # characters.
      #
      # @return [String]
      def esrejendomsnr = @hash["esrejendomsnr"]

      # Status of the address zone: `Byzone`, `Sommerhusområde` or `Landzone`.
      #
      # @return [String]
      def zone = @hash["zone"]

      # Indicates whether the address is connected by a bridge.
      #
      # @return [Boolean]
      def brofast = @hash["brofast"]

      # Identifier of the access address associated with the address.
      #
      # @return [String]
      def adgangsadresseid = @hash["adgangsadresseid"]

      # Identifier of the access point for the address.
      #
      # @return [String]
      def adgangspunktid = @hash["adgangspunktid"]

      # Identifier of the named road on which the access address is located.
      #
      # @return [String]
      def navngivenvej_id = @hash["navngivenvej_id"]

      # Status of the access address associated with the address: `1` = final address, `3` =
      # provisional address.
      #
      # @return [String]
      def adgangsadresse_status = @hash["adgangsadresse_status"]

      # Status of the access address indicated by the status code in Danmarks Adresseregister (DAR):
      # `2` = provisional, `3` = valid, `4` = retired, `5` = suspended.
      #
      # @return [String]
      def adgangsadresse_darstatus = @hash["adgangsadresse_darstatus"]

      # Date and time of the creation of the access address associated with the address.
      #
      # @return [String]
      def adgangsadresse_oprettet = @hash["adgangsadresse_oprettet"]

      # Date and time of the last change to the access address associated with the address.
      #
      # @return [String]
      def adgangsadresse_ændret = @hash["adgangsadresse_ændret"]

      # Date and time at which the access address became valid.
      #
      # @return [String]
      def adgangsadresse_ikrafttrædelse = @hash["adgangsadresse_ikrafttrædelse"]

      # Date and time from which the access address is retired or suspended (may be in the future).
      #
      # @return [String]
      def adgangsadresse_nedlagt = @hash["adgangsadresse_nedlagt"]

      # Unique identifier of the geographic point on the road network that represents the starting
      # point of the access route leading to the access point for the address.
      #
      # @return [String]
      def vejpunkt_id = @hash["vejpunkt_id"]

      # Date and time of the last change in Danmarks Adresseregister (DAR) to the geographic point
      # on the road network that represents the starting point of the access route leading to the
      # access point for the address.
      #
      # @return [String]
      def vejpunkt_ændret = @hash["vejpunkt_ændret"]

      # Source of the geographic point on the road network that represents the starting point of the
      # access route leading to the access point for the address.
      #
      # @return [String]
      def vejpunkt_kilde = @hash["vejpunkt_kilde"]

      # Accuracy of the geographic point on the road network that represents the starting point of
      # the access route leading to the access point for the address: `A` = exact, `B` =
      # approximate.
      #
      # @return [String]
      def vejpunkt_nøjagtighed = @hash["vejpunkt_nøjagtighed"]

      # Technical classification code for the geographic point on the road network that represents
      # the starting point of the access route leading to the access point for the address.
      #
      # @return [String]
      def vejpunkt_tekniskstandard = @hash["vejpunkt_tekniskstandard"]

      # Longitude in the WGS84 system of the geographic point on the road network that represents
      # the starting point of the access route leading to the access point for the address.
      #
      # @return [String]
      def vejpunkt_x = @hash["vejpunkt_x"]

      # Latitude in the WGS84 system of the geographic point on the road network that represents the
      # starting point of the access route leading to the access point for the address.
      #
      # @return [String]
      def vejpunkt_y = @hash["vejpunkt_y"]
    end
  end
end
