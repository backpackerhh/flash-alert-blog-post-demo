# frozen_string_literal: true

module Components
  module ContentBuffer
    def self.included(base)
      base.extend(ClassMethods)
    end

    module ClassMethods
      def content_buffer_key(key)
        define_method(:_content_buffer_key) { key }

        private :_content_buffer_key
      end
    end

    private

    def buffer_stack
      Thread.current[_content_buffer_key] ||= []
    end

    def capture_content(&block)
      buffer_stack.push([])
      result = block.call
      buffer = buffer_stack.pop

      buffer.empty? ? result.to_s : buffer.join
    end

    def append_to_buffer(html)
      buffer_stack.last << html if buffer_stack.any?

      html
    end

    def context_stack
      Thread.current[:"#{_content_buffer_key}_context"] ||= []
    end

    def set_context(metadata)
      context_stack.push(metadata)
    end

    def reset_context
      context_stack.pop
    end

    def current_context
      context_stack.last || {}
    end
  end
end
