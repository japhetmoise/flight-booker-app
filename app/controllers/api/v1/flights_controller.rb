module Api
  module V1
    class FlightsController < BaseController
      before_action :set_flight, only: [:show, :update, :destroy]

      def index
        flights = Flight.includes(:airport_from, :airport_to, :airplane, :customer)
                        .order(departure_time: :desc)
        json_response({ data: flights, count: flights.count })
      end

      def show
        json_response({ data: @flight })
      end

      def create
        flight = Flight.create!(flight_params)
        json_response({ data: flight }, :created)
      end

      def update
        @flight.update!(flight_params)
        json_response({ data: @flight })
      end

      def destroy
        @flight.destroy
        json_response({ message: "Flight deleted successfully" }, :no_content)
      end

      private

      def set_flight
        @flight = Flight.find(params[:id])
      end

      def flight_params
        params.require(:flight).permit(:airport_from_id, :airport_to_id, :departure_time, :arrival_time, :airplane_id, :customer_id)
      end
    end
  end
end
