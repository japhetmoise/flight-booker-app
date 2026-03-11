module Api
  module V1
    class UsersController < BaseController
      before_action :set_user, only: [:show, :update, :destroy]

      def index
        users = User.includes(:customer).order(:email)
        json_response({ data: users, count: users.count })
      end

      def show
        json_response({ data: @user })
      end

      def create
        user = User.create!(user_params)
        json_response({ data: user }, :created)
      end

      def update
        @user.update!(user_params)
        json_response({ data: @user })
      end

      def destroy
        @user.destroy
        json_response({ message: "User deleted successfully" }, :no_content)
      end

      private

      def set_user
        @user = User.find(params[:id])
      end

      def user_params
        params.require(:user).permit(:email, :password, :user_type, :customer_id)
      end
    end
  end
end
