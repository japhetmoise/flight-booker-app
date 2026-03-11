module Admin
  class FlightsController < ApplicationController
    before_action :require_admin
    before_action :load_options, only: [:new, :edit, :create, :update]
    before_action :set_flight, only: [:edit, :update, :destroy]

    def index
      @flights = Flight.includes(:airport_from, :airport_to, :airplane).order(departure_time: :desc)
    end

    def new
      @flight = Flight.new
    end

    def create
      @flight = Flight.new(flight_params)
      @flight.customer_id = fallback_customer.id if @flight.customer_id.blank?

      if @flight.save
        redirect_to admin_flights_path, notice: "Flight created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @flight.update(flight_params)
        redirect_to admin_flights_path, notice: "Flight updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @flight.destroy
      redirect_to admin_flights_path, notice: "Flight deleted."
    end

    private

    def set_flight
      @flight = Flight.find(params[:id])
    end

    def load_options
      @airports = Airport.order(:name)
      @airplanes = Airplane.order(:model)
      @customers = Customer.order(:last_name, :first_name)
    end

    def flight_params
      params.require(:flight).permit(:airport_from_id, :airport_to_id, :departure_time, :arrival_time, :airplane_id, :customer_id)
    end

    def fallback_customer
      Customer.find_or_create_by!(email: "unassigned@flightbooker.local") do |customer|
        customer.first_name = "Unassigned"
        customer.last_name = "Customer"
        customer.identification_number = "AUTO-UNASSIGNED"
        customer.phone = "N/A"
      end
    end
  end
end