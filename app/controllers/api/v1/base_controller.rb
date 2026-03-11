module Api
  module V1
    class BaseController < ApplicationController
      protect_from_forgery with: :null_session

      rescue_from ActiveRecord::RecordNotFound do |exception|
        render json: { error: "Record not found" }, status: :not_found
      end

      rescue_from ActiveRecord::RecordInvalid do |exception|
        render json: { error: exception.message, details: exception.record.errors }, status: :unprocessable_entity
      end

      rescue_from StandardError do |exception|
        render json: { error: exception.message }, status: :internal_server_error
      end

      def json_response(data, status = :ok)
        render json: data, status: status
      end
    end
  end
end
