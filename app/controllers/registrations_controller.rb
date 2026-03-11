class RegistrationsController < ApplicationController
  def new
    @customer = Customer.new
  end

  def create
    ActiveRecord::Base.transaction do
      customer = Customer.create!(customer_params)
      user = User.create!(
        email: customer.email.downcase,
        password: params.require(:password),
        user_type: "customer",
        customer: customer
      )

      session[:user_id] = user.id
    end

    redirect_to root_path, notice: "Account created successfully."
  rescue ActiveRecord::RecordInvalid => e
    @customer = e.record.is_a?(Customer) ? e.record : Customer.new(customer_params)
    flash.now[:alert] = e.record.errors.full_messages.join(", ")
    render :new, status: :unprocessable_entity
  end

  private

  def customer_params
    params.require(:customer).permit(:first_name, :last_name, :email, :identification_number, :phone)
  end
end