# frozen_string_literal: true

require "bigdecimal"

class Expense < Data.define(:id, :description, :amount_cents, :approved)
  AMOUNT_FORMAT = /\A\d{1,7}(\.\d{1,2})?\z/
  MUTEX = Mutex.new

  @records = []
  @archived = []
  @next_id = 0

  class << self
    def all
      MUTEX.synchronize { @records.dup }
    end

    def archived
      MUTEX.synchronize { @archived.dup }
    end

    def create(description:, amount:)
      description = description.to_s.strip
      amount = amount.to_s.strip

      return if description.empty? || !amount.match?(AMOUNT_FORMAT) || BigDecimal(amount).zero?

      MUTEX.synchronize do
        @next_id += 1
        expense = new(id: @next_id, description:, amount_cents: (BigDecimal(amount) * 100).to_i, approved: false)
        @records.unshift(expense)
        expense
      end
    end

    def approve(id)
      MUTEX.synchronize do
        index = @records.index { |expense| expense.id == id }

        @records[index] = @records[index].with(approved: true) if index
      end
    end

    def archive_approved
      MUTEX.synchronize do
        approved, @records = @records.partition(&:approved)
        @archived.concat(approved)
        approved.any?
      end
    end
  end
end
