module Api
  module V1
    class AirportsController < BaseController
      before_action :set_airport, only: [:show, :update, :destroy]

      def index
        airports = Airport.order(:name)
        json_response({ data: airports, count: airports.count })
      end

      def show
        json_response({ data: @airport })
      end

      def create
        airport = Airport.create!(airport_params)
        json_response({ data: airport }, :created)
      end

      def update
        @airport.update!(airport_params)
        json_response({ data: @airport })
      end

      def destroy
        @airport.destroy
        json_response({ message: "Airport deleted successfully" }, :no_content)
      end

      private

      def set_airport
        @airport = Airport.find(params[:id])
      end

      def airport_params
        params.require(:airport).permit(:name, :country)
      end
    end
  end
end
