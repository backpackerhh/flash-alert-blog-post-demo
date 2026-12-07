# frozen_string_literal: true

module ViewHelpers
  def render_view(view, layout: "default", locals: {}, flash: {})
    set_flash_alert_data_in_header(flash) if flash.any?

    erb :"layouts/#{layout}" do
      render_partial(view, locals:, flash: htmx_request? ? flash : {})
    end
  end

  def render_partial(partial, locals: {}, flash: {})
    content = erb(partial.to_sym, locals:, layout: false)
    content += flash_alert(**flash, oob_swap: true) if flash.any?

    content
  end

  def render_error(status_code:, message:)
    if htmx_request?
      htmx_reswap("none")
      htmx_push_url(false)

      body_content = flash_alert(type: :error, message:, oob_swap: true)
    else
      body_content = render_view(:error, locals: { message: })
    end

    halt status_code, body_content
  end

  def h(text)
    ERB::Util.html_escape(text)
  end

  def money(amount_cents)
    units, cents = amount_cents.divmod(100)

    "$#{units.to_s.reverse.scan(/\d{1,3}/).join(',').reverse}.#{format('%02d', cents)}"
  end
end
