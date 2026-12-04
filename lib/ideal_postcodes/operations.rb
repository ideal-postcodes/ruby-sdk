# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module IdealPostcodes
  # One method per API operation, named from its `operationId`. Client includes it.
  #
  # Path parameters are positional; query parameters and body properties are
  # keyword arguments. A keyword left nil is not sent.
  module Operations
    # Lookup Postcode.
    #
    # Returns the complete list of addresses for a postcode. Postcode searches are space and case
    # insensitive.
    #
    # @param postcode [String] Postcode to retrieve
    # @param filter [String, Array<String>] Restrict Result Fields
    # @param page [Integer] Page
    # @param tags [String, Array<String>] Tags
    # @param remove_organisation [Boolean, String] Remove Organisation
    # @param dataset [Array<String>] Filter by Dataset
    # @param context [String] Context
    # @return [Responses::PostcodeResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/postcodes
    def postcodes(
      postcode,
      filter: nil,
      page: nil,
      tags: nil,
      remove_organisation: nil,
      dataset: nil,
      context: nil
    )
      request(
        "GET",
        "/postcodes/{postcode}",
        :api_key,
        path: { "postcode" => postcode },
        query: {
          "filter" => filter,
          "page" => page,
          "tags" => tags,
          "remove_organisation" => remove_organisation,
          "dataset" => dataset,
          "context" => context
        },
        response: Responses::PostcodeResponse
      )
    end

    # Availability.
    #
    # Returns public information on an API Key: whether it can be used right now (`available`), the
    # search contexts the key is licensed for (`contexts`) and the context that best matches the
    # caller's IP address (`context`).
    #
    # @param key [String] API Key
    # @return [Responses::ApiKeyResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/key-availability
    def key_availability(key)
      request(
        "GET",
        "/keys/{key}",
        :none,
        path: { "key" => key },
        response: Responses::ApiKeyResponse
      )
    end

    # Details.
    #
    # Returns private data on a key: remaining lookups, licensed datasets, usage limits,
    # notification settings and the search contexts the key can serve.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @return [Responses::ApiKeyDetailsResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/key-details
    def key_details(key)
      request(
        "GET",
        "/keys/{key}/details",
        :management_key,
        path: { "key" => key },
        response: Responses::ApiKeyDetailsResponse
      )
    end

    # Update Details.
    #
    # Updates a key's settings and returns its private details. Only the fields you send change. A
    # key on an unlimited plan ignores changes to `datasets`, `daily_limit` and `monthly_limit`.
    # Datasets set by your plan cannot be changed here: sending one with a different value returns a
    # 400.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param name [String] A name for the key
    # @param daily_limit [Hash]
    # @param monthly_limit [Hash]
    # @param individual_limit [Hash]
    # @param allowed_urls [Array<String>] A list of allowed URLs. An empty list disables the check.
    #   Up to 10 allowed.
    # @param redact_days [Integer] Number of days to preserve personal data stored in your key usage
    #   history. Set to 0 to prevent personal data storage
    # @param notifications [Hash]
    # @param ip_forwarding [Boolean] Accept IP addresses forwarded in the `IDPC-Source-IP` header
    # @param datasets [Hash] Datasets you can switch on or off for this key. Datasets set by your
    #   plan (`paf`, `mr`, `nyb`, `ecad`, `ecaf`) cannot be changed here: sending one with a
    #   different value returns a 400.
    # @return [Responses::ApiKeyDetailsResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/update-key-details
    def update_key_details(
      key,
      name: nil,
      daily_limit: nil,
      monthly_limit: nil,
      individual_limit: nil,
      allowed_urls: nil,
      redact_days: nil,
      notifications: nil,
      ip_forwarding: nil,
      datasets: nil
    )
      request(
        "PUT",
        "/keys/{key}/details",
        :management_key,
        path: { "key" => key },
        body: {
          "name" => name,
          "daily_limit" => daily_limit,
          "monthly_limit" => monthly_limit,
          "individual_limit" => individual_limit,
          "allowed_urls" => allowed_urls,
          "redact_days" => redact_days,
          "notifications" => notifications,
          "ip_forwarding" => ip_forwarding,
          "datasets" => datasets
        },
        response: Responses::ApiKeyDetailsResponse
      )
    end

    # Usage Stats.
    #
    # Reports the number of lookups a key consumed over a date range, as a total and a daily
    # breakdown.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param start [Integer] Start Timestamp
    # @param end [Integer] End Timestamp
    # @param tags [String, Array<String>] Tags
    # @param licensee [String] Licensee Key
    # @return [Responses::ApiKeyUsageResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/key-usage
    def key_usage(key, start: nil, end: nil, tags: nil, licensee: nil)
      request(
        "GET",
        "/keys/{key}/usage",
        :management_key,
        path: { "key" => key },
        query: {
          "start" => start,
          "end" => binding.local_variable_get(:end),
          "tags" => tags,
          "licensee" => licensee
        },
        response: Responses::ApiKeyUsageResponse
      )
    end

    # Logs (CSV).
    #
    # Returns a CSV of the paid lookups made on a key, with the information recorded against each
    # one.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param start [Integer] Start Timestamp
    # @param end [Integer] End Timestamp
    # @param licensee [String] Licensee Key
    # @return [String]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/key-logs
    def key_logs(key, start: nil, end: nil, licensee: nil)
      request(
        "GET",
        "/keys/{key}/lookups",
        :management_key,
        path: { "key" => key },
        query: {
          "start" => start,
          "end" => binding.local_variable_get(:end),
          "licensee" => licensee
        }
      )
    end

    # Cleanse Address.
    #
    # Returns the closest matching address for a freeform address input, with Match Level indicators
    # describing how closely each element of the suggested address matches the input. The more
    # impaired the input address, the harder it is to cleanse.
    #
    # @param query [String] Freeform address input to cleanse
    # @param tags [String, Array<String>] Tags
    # @param remove_organisation [Boolean, String] Remove Organisation
    # @param context [String] Identify the country of the address to cleanse. Defaults to UK (GBR)
    # @param postcode [String] Optionally specify the postal code for the address.
    # @param post_town [String] Optionally specify the city or town of the address.
    # @param county [String] Optionally specify the county of the address.
    # @return [Responses::CleanseResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/address-cleanse
    def address_cleanse(
      query:,
      tags: nil,
      remove_organisation: nil,
      context: nil,
      postcode: nil,
      post_town: nil,
      county: nil
    )
      request(
        "POST",
        "/cleanse/addresses",
        :api_key,
        query: {
          "tags" => tags,
          "remove_organisation" => remove_organisation,
          "context" => context
        },
        body: {
          "query" => query,
          "postcode" => postcode,
          "post_town" => post_town,
          "county" => county
        },
        response: Responses::CleanseResponse
      )
    end

    # Find Address.
    #
    # Returns address suggestions for a partial address, ordered by relevance. Use it to power
    # real-time address autofill.
    #
    # @param query [String] Address Query
    # @param dataset [Array<String>] Filter by Dataset
    # @param context [String] Context
    # @param limit [Integer] Limit
    # @param bias_lonlat [String] Bias by Geolocation
    # @param bias_ip [Boolean, String] Bias by Geolocation of IP
    # @param box [String, Array<String>] Filter by Bounding Box
    # @param postcode_outward [String] Filter by Outward Code
    # @param postcode [String] Filter by postcode Restrict result set to matching postcodes only.
    #   Can be combined with query to perform a postcode and building number or name search.
    # @param postcode_area [String] Filter by Postcode Area
    # @param postcode_sector [String] Filter by Postcode Sector
    # @param post_town [String] Filter by Town or City
    # @param uprn [Integer] Filter by UPRN
    # @param country [String] Filter by country
    # @param postcode_type [String] Filter by Postcode Type
    # @param su_organisation_indicator [String] Filter by Organisation Indicator
    # @param bias_postcode_outward [String] Bias by Outward Code Boosts addresses with a matching
    #   outward code. The outward code is the first half of a postcode. For instance, the outward
    #   code of `SW1A 2AA` is `SW1A`.
    # @param bias_postcode [String] Bias by postcode Boost addresses which match postcode. Can be
    #   combined with query to perform a postcode and building number or name search.
    # @param bias_postcode_area [String] Bias by Postcode Area
    # @param bias_postcode_sector [String] Bias by Postcode Sector
    # @param bias_post_town [String] Bias by Town or City
    # @param bias_thoroughfare [String] Bias by Street
    # @param bias_country [String] Bias by Country
    # @param postal_code [String] Filter by postal code
    # @param postal_code_2 [String] Filter by postal code prefix
    # @param postal_code_3 [String] Filter by short postal code
    # @param city [String] Filter by city
    # @param state [String] Filter by state
    # @param state_code [String] Filter by state code
    # @param bias_postal_code [String] Bias by postal code
    # @param bias_postal_code_2 [String] Bias by postal code prefix
    # @param bias_postal_code_3 [String] Bias by short postal code
    # @param bias_city [String] Bias by city
    # @param bias_state [String] Bias by state
    # @param bias_state_code [String] Bias by state code
    # @param is_pobox [Boolean, String] Filter by PO Box
    # @param is_business [Boolean, String] Filter by business address
    # @return [Responses::AutocompleteResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/find-address
    def find_address(
      query: nil,
      dataset: nil,
      context: nil,
      limit: nil,
      bias_lonlat: nil,
      bias_ip: nil,
      box: nil,
      postcode_outward: nil,
      postcode: nil,
      postcode_area: nil,
      postcode_sector: nil,
      post_town: nil,
      uprn: nil,
      country: nil,
      postcode_type: nil,
      su_organisation_indicator: nil,
      bias_postcode_outward: nil,
      bias_postcode: nil,
      bias_postcode_area: nil,
      bias_postcode_sector: nil,
      bias_post_town: nil,
      bias_thoroughfare: nil,
      bias_country: nil,
      postal_code: nil,
      postal_code_2: nil,
      postal_code_3: nil,
      city: nil,
      state: nil,
      state_code: nil,
      bias_postal_code: nil,
      bias_postal_code_2: nil,
      bias_postal_code_3: nil,
      bias_city: nil,
      bias_state: nil,
      bias_state_code: nil,
      is_pobox: nil,
      is_business: nil
    )
      request(
        "GET",
        "/autocomplete/addresses",
        :api_key,
        query: {
          "query" => query,
          "dataset" => dataset,
          "context" => context,
          "limit" => limit,
          "bias_lonlat" => bias_lonlat,
          "bias_ip" => bias_ip,
          "box" => box,
          "postcode_outward" => postcode_outward,
          "postcode" => postcode,
          "postcode_area" => postcode_area,
          "postcode_sector" => postcode_sector,
          "post_town" => post_town,
          "uprn" => uprn,
          "country" => country,
          "postcode_type" => postcode_type,
          "su_organisation_indicator" => su_organisation_indicator,
          "bias_postcode_outward" => bias_postcode_outward,
          "bias_postcode" => bias_postcode,
          "bias_postcode_area" => bias_postcode_area,
          "bias_postcode_sector" => bias_postcode_sector,
          "bias_post_town" => bias_post_town,
          "bias_thoroughfare" => bias_thoroughfare,
          "bias_country" => bias_country,
          "postal_code" => postal_code,
          "postal_code_2" => postal_code_2,
          "postal_code_3" => postal_code_3,
          "city" => city,
          "state" => state,
          "state_code" => state_code,
          "bias_postal_code" => bias_postal_code,
          "bias_postal_code_2" => bias_postal_code_2,
          "bias_postal_code_3" => bias_postal_code_3,
          "bias_city" => bias_city,
          "bias_state" => bias_state,
          "bias_state_code" => bias_state_code,
          "is_pobox" => is_pobox,
          "is_business" => is_business
        },
        response: Responses::AutocompleteResponse
      )
    end

    # Resolve Address.
    #
    # Returns the complete address for an autocomplete suggestion, identified by its address ID.
    #
    # @param address [String] ID of address suggestion
    # @param tags [String, Array<String>] Tags
    # @param remove_organisation [Boolean, String] Remove Organisation
    # @return [Responses::GbrResolveAddressResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/resolve-address
    def resolve_address(address, tags: nil, remove_organisation: nil)
      request(
        "GET",
        "/autocomplete/addresses/{address}/gbr",
        :api_key,
        path: { "address" => address },
        query: { "tags" => tags, "remove_organisation" => remove_organisation },
        response: Responses::GbrResolveAddressResponse
      )
    end

    # Extract Addresses.
    #
    # Returns a list of UK addresses matching the query, ordered by relevance score. `limit`
    # defaults to 10 and caps at 100. `page` defaults to 0.
    #
    # @param query [String] Specifies the address to query.
    # @param limit [Integer] Limit
    # @param page [Integer] Page
    # @param filter [String, Array<String>] Restrict Result Fields
    # @param lon [Float] Longitude
    # @param lat [Float] Latitude
    # @param postcode_outward [String] Filter by Outward Code
    # @param postcode [String] Filter by postcode Restrict result set to matching postcodes only.
    #   Can be combined with query to perform a postcode and building number or name search.
    # @param postcode_area [String] Filter by Postcode Area
    # @param postcode_sector [String] Filter by Postcode Sector
    # @param post_town [String] Filter by Town or City
    # @param uprn [Integer] Filter by UPRN
    # @param country [String] Filter by country
    # @param postcode_type [String] Filter by Postcode Type
    # @param su_organisation_indicator [String] Filter by Organisation Indicator
    # @param box [String, Array<String>] Filter by Bounding Box
    # @param bias_postcode_outward [String] Bias by Outward Code Boosts addresses with a matching
    #   outward code. The outward code is the first half of a postcode. For instance, the outward
    #   code of `SW1A 2AA` is `SW1A`.
    # @param bias_postcode [String] Bias by postcode Boost addresses which match postcode. Can be
    #   combined with query to perform a postcode and building number or name search.
    # @param bias_postcode_area [String] Bias by Postcode Area
    # @param bias_postcode_sector [String] Bias by Postcode Sector
    # @param bias_post_town [String] Bias by Town or City
    # @param bias_thoroughfare [String] Bias by Street
    # @param bias_country [String] Bias by Country
    # @param bias_lonlat [String] Bias by Geolocation
    # @param tags [String, Array<String>] Tags
    # @param remove_organisation [Boolean, String] Remove Organisation
    # @param dataset [Array<String>] Filter by Dataset
    # @return [Responses::AddressResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/addresses
    def addresses(
      query: nil,
      limit: nil,
      page: nil,
      filter: nil,
      lon: nil,
      lat: nil,
      postcode_outward: nil,
      postcode: nil,
      postcode_area: nil,
      postcode_sector: nil,
      post_town: nil,
      uprn: nil,
      country: nil,
      postcode_type: nil,
      su_organisation_indicator: nil,
      box: nil,
      bias_postcode_outward: nil,
      bias_postcode: nil,
      bias_postcode_area: nil,
      bias_postcode_sector: nil,
      bias_post_town: nil,
      bias_thoroughfare: nil,
      bias_country: nil,
      bias_lonlat: nil,
      tags: nil,
      remove_organisation: nil,
      dataset: nil
    )
      request(
        "GET",
        "/addresses",
        :api_key,
        query: {
          "query" => query,
          "limit" => limit,
          "page" => page,
          "filter" => filter,
          "lon" => lon,
          "lat" => lat,
          "postcode_outward" => postcode_outward,
          "postcode" => postcode,
          "postcode_area" => postcode_area,
          "postcode_sector" => postcode_sector,
          "post_town" => post_town,
          "uprn" => uprn,
          "country" => country,
          "postcode_type" => postcode_type,
          "su_organisation_indicator" => su_organisation_indicator,
          "box" => box,
          "bias_postcode_outward" => bias_postcode_outward,
          "bias_postcode" => bias_postcode,
          "bias_postcode_area" => bias_postcode_area,
          "bias_postcode_sector" => bias_postcode_sector,
          "bias_post_town" => bias_post_town,
          "bias_thoroughfare" => bias_thoroughfare,
          "bias_country" => bias_country,
          "bias_lonlat" => bias_lonlat,
          "tags" => tags,
          "remove_organisation" => remove_organisation,
          "dataset" => dataset
        },
        response: Responses::AddressResponse
      )
    end

    # Find Place.
    #
    # Returns place suggestions for a query, ranked by relevance. Places cover countries,
    # administrative areas, capitals and other administrative seats.
    #
    # @param query [String] Specifies the place to query. `q` is accepted as an alias.
    # @param country_iso [String, Array<String>] Filter by Country
    # @param bias_country_iso [String, Array<String>] Bias by country ISO code Boost addresses in
    #   the given country, as a 3 letter ISO 3166-1 code. Bias by multiple countries with a
    #   comma-separated list, e.g. `GBR,IRL`.
    # @param bias_lonlat [String] Bias by Geolocation
    # @param bias_ip [Boolean, String] Bias by Geolocation of IP
    # @return [Responses::PlaceResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/find-place
    def find_place(
      query: nil,
      country_iso: nil,
      bias_country_iso: nil,
      bias_lonlat: nil,
      bias_ip: nil
    )
      request(
        "GET",
        "/places",
        :api_key,
        query: {
          "query" => query,
          "country_iso" => country_iso,
          "bias_country_iso" => bias_country_iso,
          "bias_lonlat" => bias_lonlat,
          "bias_ip" => bias_ip
        },
        response: Responses::PlaceResponse
      )
    end

    # Resolve Place.
    #
    # Returns the full place for a place ID taken from a `/places` suggestion.
    #
    # @param place [String] ID of place suggestion
    # @param tags [String, Array<String>] Tags
    # @return [Responses::ResolvePlaceResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/resolve-place
    def resolve_place(place, tags: nil)
      request(
        "GET",
        "/places/{place}",
        :api_key,
        path: { "place" => place },
        query: { "tags" => tags },
        response: Responses::ResolvePlaceResponse
      )
    end

    # List.
    #
    # Returns a key's licensees, oldest first, up to 100 per request. The list omits cancelled
    # licensees. The key must be enabled for sublicensing.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param starting_after [String] ID of the licensee after which to list results. Pass the `id`
    #   of the last licensee on the previous page.
    # @param limit [Integer] Limit
    # @param query [String] Filter results by licensee name. `q` is accepted as an alias.
    # @return [Responses::LicenseesResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/list-licensees
    def list_licensees(key, starting_after: nil, limit: nil, query: nil)
      request(
        "GET",
        "/keys/{key}/licensees",
        :management_key,
        path: { "key" => key },
        query: { "starting_after" => starting_after, "limit" => limit, "query" => query },
        response: Responses::LicenseesResponse
      )
    end

    # Create.
    #
    # Creates a licensee on a key and returns it with its generated `sl_` key. The key must be
    # enabled for sublicensing.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param name [String] Licensee individual or organisation name
    # @param address [String] Licensee's first, second and third line address as well as post town
    #   concatenated by commas
    # @param postcode [String] Licensee's postcode
    # @param whitelist [Array<String>] A list of allowed URLs. An empty list disables the check.
    # @param daily [Hash]
    # @return [Responses::LicenseeResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/create-licensee
    def create_licensee(key, name: nil, address: nil, postcode: nil, whitelist: nil, daily: nil)
      request(
        "POST",
        "/keys/{key}/licensees",
        :management_key,
        path: { "key" => key },
        body: {
          "name" => name,
          "address" => address,
          "postcode" => postcode,
          "whitelist" => whitelist,
          "daily" => daily
        },
        response: Responses::LicenseeResponse
      )
    end

    # Retrieve.
    #
    # Returns a licensee by its `sl_` key. A cancelled or unknown licensee returns `404`.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @return [Responses::LicenseeResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/retrieve-licensee
    def retrieve_licensee(key, licensee)
      request(
        "GET",
        "/keys/{key}/licensees/{licensee}",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        response: Responses::LicenseeResponse
      )
    end

    # Cancel.
    #
    # Cancels a licensee. Its key stops working and it drops out of the licensee list. Contact us to
    # reverse it.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @return [Responses::DeleteLicenseeResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/delete-licensee
    def delete_licensee(key, licensee)
      request(
        "DELETE",
        "/keys/{key}/licensees/{licensee}",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        response: Responses::DeleteLicenseeResponse
      )
    end

    # Update.
    #
    # Updates a licensee's address, postcode, allowed URLs and daily limit. Returns the updated
    # licensee. The name is fixed at creation.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @param name [String] Licensee individual or organisation name
    # @param address [String] Licensee's first, second and third line address as well as post town
    #   concatenated by commas
    # @param postcode [String] Licensee's postcode
    # @param whitelist [Array<String>] A list of allowed URLs. An empty list disables the check.
    # @param daily [Hash]
    # @return [Responses::LicenseeResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/update-licensee
    def update_licensee(
      key,
      licensee,
      name: nil,
      address: nil,
      postcode: nil,
      whitelist: nil,
      daily: nil
    )
      request(
        "POST",
        "/keys/{key}/licensees/{licensee}",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        body: {
          "name" => name,
          "address" => address,
          "postcode" => postcode,
          "whitelist" => whitelist,
          "daily" => daily
        },
        response: Responses::LicenseeResponse
      )
    end

    # Regenerate Key.
    #
    # Regenerates a licensee's key and returns the licensee with the new key. The previous key stops
    # working immediately, so update any integration that uses it.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @return [Responses::LicenseeResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/regenerate-licensee-key
    def regenerate_licensee_key(key, licensee)
      request(
        "POST",
        "/keys/{key}/licensees/{licensee}/regenerate-key",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        response: Responses::LicenseeResponse
      )
    end

    # List.
    #
    # Returns every configuration stored against a key, oldest first.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @return [Responses::ConfigsResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/list-configs
    def list_configs(key)
      request(
        "GET",
        "/keys/{key}/configs",
        :management_key,
        path: { "key" => key },
        response: Responses::ConfigsResponse
      )
    end

    # Create.
    #
    # Creates a named configuration on a key and returns it.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param name [String] A unique name to identify the configuration payload
    # @param payload [String] A serialised payload of up to `65536` characters
    # @return [Responses::ConfigResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/create-config
    def create_config(key, name:, payload:)
      request(
        "POST",
        "/keys/{key}/configs",
        :management_key,
        path: { "key" => key },
        body: { "name" => name, "payload" => payload },
        response: Responses::ConfigResponse
      )
    end

    # Retrieve.
    #
    # Returns a configuration by name. This request needs no `user_token`, so a browser integration
    # can read its own configuration at runtime.
    #
    # @param key [String] API Key
    # @param config [String] Configuration Name
    # @return [Responses::ConfigResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/retrieve-config
    def retrieve_config(key, config)
      request(
        "GET",
        "/keys/{key}/configs/{config}",
        :none,
        path: { "key" => key, "config" => config },
        response: Responses::ConfigResponse
      )
    end

    # Delete.
    #
    # Permanently deletes a configuration object.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param config [String] Configuration Name
    # @return [Responses::DeleteConfigResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/delete-config
    def delete_config(key, config)
      request(
        "DELETE",
        "/keys/{key}/configs/{config}",
        :management_key,
        path: { "key" => key, "config" => config },
        response: Responses::DeleteConfigResponse
      )
    end

    # Update.
    #
    # Replaces a configuration's payload and returns the updated configuration. The name is fixed at
    # creation.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param config [String] Configuration Name
    # @param payload [String] A serialised payload of up to `65536` characters
    # @return [Responses::ConfigResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/update-config
    def update_config(key, config, payload: nil)
      request(
        "POST",
        "/keys/{key}/configs/{config}",
        :management_key,
        path: { "key" => key, "config" => config },
        body: { "payload" => payload },
        response: Responses::ConfigResponse
      )
    end

    # Email Validation.
    #
    # Validates an email address and reports whether it is deliverable.
    #
    # @param query [String] Specifies the email address to validate
    # @param tags [String, Array<String>] Tags
    # @return [Responses::EmailResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/email-validation
    def email_validation(query:, tags: nil)
      request(
        "GET",
        "/emails",
        :api_key,
        query: { "query" => query, "tags" => tags },
        response: Responses::EmailResponse
      )
    end

    # Phone Number Validation.
    #
    # Validates a phone number and returns its country, its national and international formats, and
    # the network it was originally assigned to.
    #
    # @param query [String] Specifies the phone number to validate. Phone number must include a
    #   country code in an acceptable format. For instance, UK phone numbers should be prefixed with
    #   `+44`, `44` or `0044`.
    # @param current_carrier [Boolean, String] When set to `true`, the API retrieves and populates
    #   the current network of the phone number.
    # @param tags [String, Array<String>] Tags
    # @return [Responses::PhoneNumberResponse]
    # @see https://docs.ideal-postcodes.co.uk/docs/sdks/ruby/endpoints/phone-number-validation
    def phone_number_validation(query:, current_carrier: nil, tags: nil)
      request(
        "GET",
        "/phone_numbers",
        :api_key,
        query: { "query" => query, "current_carrier" => current_carrier, "tags" => tags },
        response: Responses::PhoneNumberResponse
      )
    end
  end
end
