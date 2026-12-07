# frozen_string_literal: true

require "sinatra/base"
require_relative "components"
require_relative "helpers/request_helpers"
require_relative "helpers/view_helpers"
require_relative "expense"

class App < Sinatra::Base
  SAMPLE_ALERTS = {
    success: { message: "Your budget has been saved" },
    info: { message: "Your monthly report is ready", duration_in_seconds: 3 },
    warning: { message: "You have spent 90% of your monthly budget", duration_in_seconds: 7 },
    error: { message: "Unable to sync your bank account. Please try again." }
  }.freeze

  set :root, __dir__

  helpers Components::Icon,
          Components::Alert,
          Components::FlashAlert,
          RequestHelpers,
          ViewHelpers

  [
    ["Team lunch", "48.50"],
    ["Train tickets", "120"],
    ["Office supplies", "32.75"]
  ].each do |description, amount|
    Expense.create(description:, amount:)
  end

  get "/" do
    render_view :index, locals: { expenses: Expense.all }
  end

  post "/expenses" do
    expense = Expense.create(description: params[:description], amount: params[:amount])

    if expense
      status 201
      render_partial :_expense,
                     locals: { expense: },
                     flash: { type: :success, message: "Expense added" }
    else
      status 422
      htmx_reswap("none")
      flash_alert(type: :error, message: "Unable to add the expense", oob_swap: true)
    end
  end

  post "/expenses/archive" do
    if Expense.archive_approved
      htmx_location("/archive", flash: { type: :success, message: "Expenses archived" })
      status 201
      body ""
    else
      htmx_reswap("none")
      flash_alert(type: :warning, message: "There are no approved expenses to archive", oob_swap: true)
    end
  end

  post "/expenses/:id/approve" do
    expense = Expense.approve(params[:id].to_i)

    if expense.nil?
      render_error(status_code: 404, message: "Expense not found")
    end

    render_partial :_expense,
                   locals: { expense: },
                   flash: { type: :success, message: "Expense approved" }
  end

  post "/budget" do
    status 422
    htmx_reswap("none")
    flash_alert(type: :error, message: "Unable to save the budget", oob_swap: true)
  end

  get "/report" do
    render_view :report, flash: { type: :error, message: "Unable to load the monthly report" }
  end

  get "/archive" do
    render_view :archive, locals: { expenses: Expense.archived }
  end

  get "/notify/burst" do
    SAMPLE_ALERTS.map { |type, alert| flash_alert(type:, **alert, oob_swap: true) }.join
  end

  get "/notify/:type" do
    type = params[:type].to_sym

    if !SAMPLE_ALERTS.key?(type)
      render_error(status_code: 400, message: "Unknown notification type")
    end

    flash_alert(type:, **SAMPLE_ALERTS[type], oob_swap: true)
  end
end
