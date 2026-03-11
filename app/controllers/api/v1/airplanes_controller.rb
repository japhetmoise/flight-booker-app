module Api
  module V1
    class AirplanesController < BaseController
      before_action :set_airplane, only: [:show, :update, :destroy]

      def index
        airplanes = Airplane.includes(:company).order("companies.name, airplanes.model")
        json_response({ data: airplanes, count: airplanes.count })
      end

      def show
        json_response({ data: @airplane })
      end

      def create
        airplane = Airplane.create!(airplane_params)
        json_response({ data: airplane }, :created)
      end

      def update
        @airplane.update!(airplane_params)
        json_response({ data: @airplane })
      end

      def destroy
        @airplane.destroy
        json_response({ message: "Airplane deleted successfully" }, :no_content)
      end

      private

      def set_airplane
        @airplane = Airplane.find(params[:id])
      end

      def airplane_params
        params.require(:airplane).permit(:model, :seats_number, :company_id)
      end
    end
  end
end
