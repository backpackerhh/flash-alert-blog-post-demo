# frozen_string_literal: true

module Components
  module FlashAlert
    CONTAINER_ID = "flash-alert-container"

    DEFAULT_DURATION_IN_SECONDS = 5
    DURATION_IN_SECONDS_BY_TYPE = {
      error: 10
    }.freeze

    def flash_alert(
      type:,
      message:,
      duration_in_seconds: DURATION_IN_SECONDS_BY_TYPE[type.to_s.to_sym] || DEFAULT_DURATION_IN_SECONDS,
      oob_swap: false
    )
      type = type.to_s.to_sym

      raise ArgumentError, "Invalid flash alert type: #{type}" if !Alert::VARIANTS.key?(type)

      return "" if message.to_s.strip.empty?

      container_id = CONTAINER_ID
      content = Components.load_template("flash_alert/_alert_content.erb", binding)

      if oob_swap
        content = Components.load_template("flash_alert/_swap_oob_container.erb", binding)
      end

      content
    end

    def flash_alert_container(
      type: nil,
      message: nil,
      duration_in_seconds: DURATION_IN_SECONDS_BY_TYPE[type.to_s.to_sym] || DEFAULT_DURATION_IN_SECONDS
    )
      content = if type.nil? || message.nil?
        ""
      else
        flash_alert(type:, message:, duration_in_seconds:)
      end

      container_id = CONTAINER_ID

      Components.load_template("flash_alert/_default_container.erb", binding)
    end
  end
end
