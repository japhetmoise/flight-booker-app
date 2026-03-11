module Admin
  class AirportsController < ApplicationController
    before_action :require_admin
    before_action :set_airport, only: [:edit, :update, :destroy]

    def index
      @airports = Airport.order(:name)
    end

    def new
      @airport = Airport.new
    end

    def create
      @airport = Airport.new(airport_params)
      if @airport.save
        redirect_to admin_airports_path, notice: "Airport created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @airport.update(airport_params)
        redirect_to admin_airports_path, notice: "Airport updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @airport.destroy
      redirect_to admin_airports_path, notice: "Airport deleted."
    rescue ActiveRecord::DeleteRestrictionError
      redirect_to admin_airports_path, alert: "Cannot delete airport because it has associated flights."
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
