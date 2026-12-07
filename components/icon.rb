# frozen_string_literal: true

module Components
  module Icon
    PATHS = {
      "success" => '<circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/>',
      "warning" => '<path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3"/>' \
                   '<path d="M12 9v4"/><path d="M12 17h.01"/>',
      "error" => '<circle cx="12" cy="12" r="10"/><path d="m15 9-6 6"/><path d="m9 9 6 6"/>',
      "info" => '<circle cx="12" cy="12" r="10"/><path d="M12 16v-4"/><path d="M12 8h.01"/>',
      "close" => '<path d="M18 6 6 18"/><path d="m6 6 12 12"/>'
    }.freeze

    def icon(name, color: "currentColor", size: 20)
      raise ArgumentError, "Unsupported icon: #{name}" if !PATHS.key?(name)

      <<~SVG.strip
        <svg
          width="#{size}"
          height="#{size}"
          viewBox="0 0 24 24"
          fill="none"
          stroke="#{color}"
          stroke-width="2"
          stroke-linecap="round"
          stroke-linejoin="round"
          aria-hidden="true"
        >#{PATHS[name]}</svg>
      SVG
    end
  end
end
