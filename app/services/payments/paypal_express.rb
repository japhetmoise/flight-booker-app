module Payments
  class PaypalExpress
    def initialize(amount:, return_url:, cancel_url:)
      @amount = amount
      @return_url = return_url
      @cancel_url = cancel_url
    end

    def checkout_url
      configured? ? gateway_checkout_url : fallback_checkout_url
    rescue StandardError
      fallback_checkout_url
    end

    private

    attr_reader :amount, :return_url, :cancel_url

    def configured?
      ENV["PAYPAL_USERNAME"].present? && ENV["PAYPAL_PASSWORD"].present? && ENV["PAYPAL_SIGNATURE"].present?
    end

    def gateway_checkout_url
      require "paypal/express"

      response = ::Paypal::Express::Request.new(
        username: ENV.fetch("PAYPAL_USERNAME"),
        password: ENV.fetch("PAYPAL_PASSWORD"),
        signature: ENV.fetch("PAYPAL_SIGNATURE")
      ).setup(
        amount * 100,
        ip: "127.0.0.1",
        return_url: return_url,
        cancel_return_url: cancel_url,
        currency_code: "USD",
        allow_guest_checkout: true,
        items: [{ name: "Flight booking", description: "Flight Booker payment", quantity: 1, amount: amount * 100 }]
      )

      ::Paypal::Express::Checkout.new(response.token).url
    end

    def fallback_checkout_url
      separator = return_url.include?("?") ? "&" : "?"
      "#{return_url}#{separator}reference=SIM-#{SecureRandom.hex(4).upcase}"
    end
  end
end