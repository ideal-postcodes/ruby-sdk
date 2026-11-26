# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  module Types
    # South Korea MOIS Address
    #
    # A South Korean road name address (도로명주소) as published by the Ministry of the Interior and
    # Safety (MOIS).
    #
    # Every address is indexed twice, once in Hangul and once in Revised Romanization. `line_1` and
    # `line_2` follow the language of the matched document; the API returns the underlying MOIS
    # fields under their original Hangul names.
    #
    # Korean-named fields are empty strings when the source record does not carry a value.
    class MoisAddress < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Dataset the address originates from.
      #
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

      # Language represented by 2 letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # Jibeon (land lot) number: `지번본번_번지` and `지번부번_호` joined by a hyphen.
      #
      # @return [String]
      def address = @hash["address"]

      # First address line.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Second address line.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Preferred city name.
      #
      # @return [String]
      def city = @hash["city"]

      # Preferred province name.
      #
      # @return [String]
      def province = @hash["province"]

      # Legal town name.
      #
      # @return [String]
      def 법정읍면동명 = @hash["법정읍면동명"]

      # Legal district code.
      #
      # @return [String]
      def 법정동코드 = @hash["법정동코드"]

      # Legal name.
      #
      # @return [String]
      def 법정리명 = @hash["법정리명"]

      # Note 1.
      #
      # @return [String]
      def 비고1 = @hash["비고1"]

      # Note 2.
      #
      # @return [String]
      def 비고2 = @hash["비고2"]

      # Changed street name address.
      #
      # @return [String]
      def 변동전도로명주소 = @hash["변동전도로명주소"]

      # Change history information.
      #
      # @return [String]
      def 변경이력정보 = @hash["변경이력정보"]

      # Change history reason.
      #
      # @return [String]
      def 변경이력사유 = @hash["변경이력사유"]

      # Previous road name address.
      #
      # @return [String]
      def 변경전_도로명주소 = @hash["변경전_도로명주소"]

      # Change reason.
      #
      # @return [String]
      def 변경사유 = @hash["변경사유"]

      # Change reason code.
      #
      # @return [String]
      def 변경사유코드 = @hash["변경사유코드"]

      # Floor serial number.
      #
      # @return [String]
      def 층일련번호 = @hash["층일련번호"]

      # Floor name.
      #
      # @return [String]
      def 층명칭 = @hash["층명칭"]

      # Is representative address.
      #
      # @return [String]
      def 대표지번여부 = @hash["대표지번여부"]

      # Is representative.
      #
      # @return [String]
      def 대표여부 = @hash["대표여부"]

      # Bulk delivery location name.
      #
      # @return [String]
      def 다량배달처명 = @hash["다량배달처명"]

      # Building serial number.
      #
      # @return [String]
      def 동일련번호 = @hash["동일련번호"]

      # Building name.
      #
      # @return [String]
      def 동명칭 = @hash["동명칭"]

      # Road name.
      #
      # @return [String]
      def 도로명 = @hash["도로명"]

      # Romanised road name.
      #
      # @return [String]
      def 도로명_로마자 = @hash["도로명_로마자"]

      # Road name number.
      #
      # @return [String]
      def 도로명번호 = @hash["도로명번호"]

      # Road name code.
      #
      # @return [String]
      def 도로명코드 = @hash["도로명코드"]

      # Road name code creation date.
      #
      # @return [String]
      def 도로명코드_고시일자 = @hash["도로명코드_고시일자"]

      # Road name code deletion date.
      #
      # @return [String]
      def 도로명코드_말소일자 = @hash["도로명코드_말소일자"]

      # Town classification.
      #
      # @return [String]
      def 읍면동구분 = @hash["읍면동구분"]

      # Town serial number.
      #
      # @return [String]
      def 읍면동일련번호 = @hash["읍면동일련번호"]

      # Town code.
      #
      # @return [String]
      def 읍면동코드 = @hash["읍면동코드"]

      # Town name.
      #
      # @return [String]
      def 읍면동명 = @hash["읍면동명"]

      # Romanised town name.
      #
      # @return [String]
      def 읍면동명_로마자 = @hash["읍면동명_로마자"]

      # Building name in building register.
      #
      # @return [String]
      def 건축물대장_건물명 = @hash["건축물대장_건물명"]

      # Building number.
      #
      # @return [String]
      def 건물본번 = @hash["건물본번"]

      # Building sub-number.
      #
      # @return [String]
      def 건물부번 = @hash["건물부번"]

      # Building management number.
      #
      # @return [String]
      def 건물관리번호 = @hash["건물관리번호"]

      # Basic area number.
      #
      # @return [String]
      def 기초구역번호 = @hash["기초구역번호"]

      # Is apartment.
      #
      # @return [String]
      def 공동주택여부 = @hash["공동주택여부"]

      # Creation date.
      #
      # @return [String]
      def 고시일자 = @hash["고시일자"]

      # Management number.
      #
      # @return [String]
      def 관리번호 = @hash["관리번호"]

      # Administrative district code.
      #
      # @return [String]
      def 행정동코드 = @hash["행정동코드"]

      # Administrative district name.
      #
      # @return [String]
      def 행정동명 = @hash["행정동명"]

      # Unit serial number.
      #
      # @return [String]
      def 호일련번호 = @hash["호일련번호"]

      # Unit name.
      #
      # @return [String]
      def 호명칭 = @hash["호명칭"]

      # Unit suffix serial number.
      #
      # @return [String]
      def 호접미사일련번호 = @hash["호접미사일련번호"]

      # Unit suffix name.
      #
      # @return [String]
      def 호접미사명칭 = @hash["호접미사명칭"]

      # Movement reason code.
      #
      # @return [String]
      def 이동사유코드 = @hash["이동사유코드"]

      # Serial number.
      #
      # @return [String]
      def 일련번호 = @hash["일련번호"]

      # Address serial number.
      #
      # @return [String]
      def 지번일련번호 = @hash["지번일련번호"]

      # Jibeon (land lot) main number.
      #
      # @return [String]
      def 지번본번_번지 = @hash["지번본번_번지"]

      # Jibeon (land lot) sub-number.
      #
      # @return [String]
      def 지번부번_호 = @hash["지번부번_호"]

      # Is basement.
      #
      # @return [String]
      def 지하구분 = @hash["지하구분"]

      # Level (ground level, underground, aerial).
      #
      # @return [String]
      def 지하여부 = @hash["지하여부"]

      # Is mountain.
      #
      # @return [String]
      def 산여부 = @hash["산여부"]

      # Upper road name.
      #
      # @return [String]
      def 상위도로명 = @hash["상위도로명"]

      # Upper road name number.
      #
      # @return [String]
      def 상위도로명번호 = @hash["상위도로명번호"]

      # Detailed building name.
      #
      # @return [String]
      def 상세건물명 = @hash["상세건물명"]

      # Whether detailed address assigned.
      #
      # @return [String]
      def 상세주소_부여여부 = @hash["상세주소_부여여부"]

      # Whether detailed address exists.
      #
      # @return [String]
      def 상세주소여부 = @hash["상세주소여부"]

      # In use.
      #
      # @return [String]
      def 사용여부 = @hash["사용여부"]

      # City name.
      #
      # @return [String]
      def 시도명 = @hash["시도명"]

      # Romanised city name.
      #
      # @return [String]
      def 시도명_로마자 = @hash["시도명_로마자"]

      # District (sigungu) building name, as recorded in the address DB (주소DB).
      #
      # @return [String]
      def 시군구_건물명 = @hash["시군구_건물명"]

      # District code.
      #
      # @return [String]
      def 시군구코드 = @hash["시군구코드"]

      # District name.
      #
      # @return [String]
      def 시군구명 = @hash["시군구명"]

      # Romanised district name.
      #
      # @return [String]
      def 시군구명_로마자 = @hash["시군구명_로마자"]

      # District (sigungu) building name, as recorded in the building and PO box DBs (건물DB,
      # 사서함주소DB).
      #
      # @return [String]
      def 시군구용_건물명 = @hash["시군구용_건물명"]

      # Postal sequence number.
      #
      # @return [String]
      def 우편일련번호 = @hash["우편일련번호"]

      # Postal code.
      #
      # @return [String]
      def 우편번호 = @hash["우편번호"]

      # Postal code serial number.
      #
      # @return [String]
      def 우편번호_일련번호 = @hash["우편번호_일련번호"]

      # English legal name.
      #
      # @return [String]
      def 영문_법정리명 = @hash["영문_법정리명"]

      # English town name.
      #
      # @return [String]
      def 영문읍면동명 = @hash["영문읍면동명"]

      # English legal town name.
      #
      # @return [String]
      def 영문_법정읍면동명 = @hash["영문_법정읍면동명"]

      # English road name.
      #
      # @return [String]
      def 영문도로명 = @hash["영문도로명"]

      # English city name.
      #
      # @return [String]
      def 영문시도명 = @hash["영문시도명"]

      # English district name.
      #
      # @return [String]
      def 영문시군구명 = @hash["영문시군구명"]
    end
  end
end
