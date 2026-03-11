module Admin
  class CompaniesController < ApplicationController
    before_action :require_admin
    before_action :set_company, only: [:edit, :update, :destroy]

    def index
      @companies = Company.order(:name)
    end

    def new
      @company = Company.new
    end

    def create
      @company = Company.new(company_params)
      if @company.save
        redirect_to admin_companies_path, notice: "Company created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @company.update(company_params)
        redirect_to admin_companies_path, notice: "Company updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @company.destroy
      redirect_to admin_companies_path, notice: "Company deleted."
    rescue ActiveRecord::DeleteRestrictionError
      redirect_to admin_companies_path, alert: "Cannot delete company because it has associated airplanes."
    end

    private

    def set_company
      @company = Company.find(params[:id])
    end

    def company_params
      params.require(:company).permit(:name)
    end
  end
end
