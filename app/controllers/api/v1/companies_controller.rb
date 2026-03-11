module Api
  module V1
    class CompaniesController < BaseController
      before_action :set_company, only: [:show, :update, :destroy]

      def index
        companies = Company.order(:name)
        json_response({ data: companies, count: companies.count })
      end

      def show
        json_response({ data: @company })
      end

      def create
        company = Company.create!(company_params)
        json_response({ data: company }, :created)
      end

      def update
        @company.update!(company_params)
        json_response({ data: @company })
      end

      def destroy
        @company.destroy
        json_response({ message: "Company deleted successfully" }, :no_content)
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
end
