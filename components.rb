# frozen_string_literal: true

require "erb"

require_relative "components/content_buffer"
require_relative "components/icon"
require_relative "components/alert"
require_relative "components/flash_alert"

module Components
  TEMPLATES_PATH = File.expand_path("components", __dir__)

  @templates_cache = {}

  def self.load_template(relative_template_path, template_binding)
    template_path = File.join(TEMPLATES_PATH, relative_template_path)

    @templates_cache[template_path] ||= ERB.new(File.read(template_path))
    @templates_cache[template_path].result(template_binding)
  end
end
