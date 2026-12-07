# frozen_string_literal: true

module Components
  module Alert
    include ContentBuffer

    content_buffer_key :alert_buffer_stack

    VARIANTS = {
      success: {
        background: "bg-emerald-50",
        border: "border-emerald-700",
        icon_color: "#16A34A",
        icon_name: "success"
      },
      warning: {
        background: "bg-orange-50",
        border: "border-amber-700",
        icon_color: "#D97706",
        icon_name: "warning"
      },
      error: {
        background: "bg-red-50",
        border: "border-red-700",
        icon_color: "#B91C1C",
        icon_name: "error"
      },
      info: {
        background: "bg-blue-50",
        border: "border-blue-500",
        icon_color: "#1274C4",
        icon_name: "info"
      }
    }.freeze

    def alert(variant:, dismissible: false, extra_classes: "", &block)
      set_context(variant:, icon: nil)

      content = capture_content(&block)
      alert_icon = current_context[:icon]

      reset_context

      Components.load_template("alert/_alert.erb", binding)
    end

    def alert_icon(icon_name = nil)
      variant = current_context[:variant]

      current_context[:icon] = icon(
        icon_name || VARIANTS.dig(variant, :icon_name),
        color: VARIANTS.dig(variant, :icon_color)
      )

      ""
    end

    def alert_title(&block)
      content = capture_content(&block)

      result = Components.load_template("alert/_title.erb", binding)

      append_to_buffer(result)
    end

    private

    def alert_classes(variant:, extra_classes:, dismissible:)
      classes = [
        "relative",
        "overflow-hidden",
        "rounded-lg",
        "p-4",
        "border-b-4",
        VARIANTS.dig(variant, :background),
        VARIANTS.dig(variant, :border)
      ]
      classes << "pr-10" if dismissible
      classes << extra_classes

      classes.join(" ")
    end
  end
end
