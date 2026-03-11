module Api
  module V1
    class BookingsController < BaseController
      before_action :set_booking, only: [:show, :update, :destroy]

      def index
        bookings = Booking.includes(:customer, :flight)
                          .order(created_at: :desc)
        json_response({ data: bookings, count: bookings.count })
      end

      def show
        json_response({ data: @booking })
      end

      def create
        booking = Booking.create!(booking_params)
        json_response({ data: booking }, :created)
      end

      def update
        @booking.update!(booking_params)
        json_response({ data: @booking })
      end

      def destroy
        @booking.destroy
        json_response({ message: "Booking deleted successfully" }, :no_content)
      end

      private

      def set_booking
        @booking = Booking.find(params[:id])
      end

      def booking_params
        params.require(:booking).permit(:customer_id, :flight_id, :total_amount, :status, :payment_method, :payment_reference)
      end
    end
  end
end
