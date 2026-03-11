module Api
  module V1
    class CustomersController < BaseController
      before_action :set_customer, only: [:show, :update, :destroy]

      def index
        customers = Customer.order(:last_name, :first_name)
        json_response({ data: customers, count: customers.count })
      end

      def show
        json_response({ data: @customer })
      end

      def create
        customer = Customer.create!(customer_params)
        json_response({ data: customer }, :created)
      end

      def update
        @customer.update!(customer_params)
        json_response({ data: @customer })
      end

      def destroy
        @customer.destroy
        json_response({ message: "Customer deleted successfully" }, :no_content)
      end

      private

      def set_customer
        @customer = Customer.find(params[:id])
      end

      def customer_params
        params.require(:customer).permit(:first_name, :last_name, :email, :identification_number, :phone)
      end
    end
  end
end
