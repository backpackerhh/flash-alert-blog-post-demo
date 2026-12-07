# frozen_string_literal: true

require "json"

module RequestHelpers
  HTMX_REQUEST_HEADER_NAME = "HX-Request"
  HTMX_LOCATION_HEADER_NAME = "HX-Location"
  HTMX_PUSH_URL_HEADER_NAME = "HX-Push-Url"
  HTMX_RESWAP_HEADER_NAME = "HX-Reswap"
  HTMX_FLASH_ALERT_HEADER_NAME = "HX-Flash-Message"

  def htmx_request?
    request.env[rack_header_name_from(HTMX_REQUEST_HEADER_NAME)] == "true"
  end

  def htmx_reswap(swap)
    response.set_header(HTMX_RESWAP_HEADER_NAME, swap)
  end

  def htmx_push_url(value)
    response.set_header(HTMX_PUSH_URL_HEADER_NAME, value.to_s)
  end

  def htmx_location(path, headers: {}, target: "body", flash: {})
    headers = headers.merge(HTMX_FLASH_ALERT_HEADER_NAME => flash.to_json) if flash.any?

    response.set_header(HTMX_LOCATION_HEADER_NAME, { path:, headers:, target: }.to_json)
  end

  def flash_alert_data_from_header
    JSON.parse(request.env[rack_header_name_from(HTMX_FLASH_ALERT_HEADER_NAME)] || "{}", symbolize_names: true)
  rescue JSON::ParserError
    {}
  end

  def set_flash_alert_data_in_header(flash = {})
    request.env[rack_header_name_from(HTMX_FLASH_ALERT_HEADER_NAME)] = flash.to_json
  end

  private

  def rack_header_name_from(header_name)
    "HTTP_#{header_name.to_s.upcase.tr('-', '_')}"
  end
end
