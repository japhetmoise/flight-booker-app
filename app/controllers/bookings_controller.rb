class BookingsController < ApplicationController
  before_action :require_login

  def index
    @bookings = current_user.customer&.bookings&.includes(flight: [:airport_from, :airport_to, :airplane])&.order(created_at: :desc) || []
  end

  def new
    @flight = Flight.includes(:airport_from, :airport_to, :airplane).find(params.require(:flight_id))
    @price_usd = price_for(@flight)
  end

  def create
    flight = Flight.find(params.require(:flight_id))
    booking = Booking.create!(
      customer: current_user.customer,
      flight: flight,
      total_amount: price_for(flight),
      status: "pending",
      payment_method: "paypal_express"
    )

    session[:pending_booking_id] = booking.id
    redirect_to billing_path
  end

  private

  def price_for(flight)
    route_factor = (flight.airport_to_id - flight.airport_from_id).abs + 1
    (120 + route_factor * 35).to_i
  end
end