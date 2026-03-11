class BillingsController < ApplicationController
  before_action :require_login

  def show
    @pending_booking = pending_booking
    return if @pending_booking.present?

    redirect_to root_path, alert: "No booking is pending. Please choose a flight first."
  end

  def checkout
    pending = pending_booking
    if pending.blank?
      redirect_to root_path, alert: "No booking is pending."
      return
    end

    pending.update!(status: "processing")

    paypal = Payments::PaypalExpress.new(
      amount: pending.total_amount,
      return_url: billing_success_url,
      cancel_url: billing_cancel_url
    )

    redirect_to paypal.checkout_url
  end

  def success
    booking = pending_booking
    if booking.blank?
      redirect_to bookings_path, alert: "No booking found for payment callback."
      return
    end

    reference = params[:token].presence || params[:reference].presence || "SIM-#{SecureRandom.hex(4).upcase}"
    booking.update!(status: "paid", payment_reference: reference)

    @reference = reference
    @pending_booking = booking
    session.delete(:pending_booking_id)
  end

  def cancel
    @pending_booking = pending_booking
    @pending_booking&.update!(status: "cancelled")
    session.delete(:pending_booking_id)
  end

  private

  def pending_booking
    return if session[:pending_booking_id].blank?

    current_user.customer&.bookings&.find_by(id: session[:pending_booking_id])
  end
end