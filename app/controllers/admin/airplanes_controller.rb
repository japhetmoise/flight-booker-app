module Admin
  class AirplanesController < ApplicationController
    before_action :require_admin
    before_action :set_airplane, only: [:edit, :update, :destroy]

    def index
      @airplanes = Airplane.includes(:company).order("companies.name, airplanes.model")
    end

    def new
      @airplane = Airplane.new
      @companies = Company.order(:name)
    end

    def create
      @airplane = Airplane.new(airplane_params)
      if @airplane.save
        redirect_to admin_airplanes_path, notice: "Airplane created successfully."
      else
        @companies = Company.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @companies = Company.order(:name)
    end

    def update
      if @airplane.update(airplane_params)
        redirect_to admin_airplanes_path, notice: "Airplane updated successfully."
      else
        @companies = Company.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @airplane.destroy
      redirect_to admin_airplanes_path, notice: "Airplane deleted."
    rescue ActiveRecord::DeleteRestrictionError
      redirect_to admin_airplanes_path, alert: "Cannot delete airplane because it has associated flights."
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
