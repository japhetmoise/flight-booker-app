class FlightsController < ApplicationController
  def index
    @airports = Airport.order(:name)
    @flights = search_results
  end

  private

  def search_results
    scope = Flight.includes(:airport_from, :airport_to, :airplane)

    if params[:from_airport_id].present?
      scope = scope.where(airport_from_id: params[:from_airport_id])
    end

    if params[:to_airport_id].present?
      scope = scope.where(airport_to_id: params[:to_airport_id])
    end

    if params[:departure_date].present?
      date = Date.parse(params[:departure_date])
      scope = scope.where(departure_time: date.beginning_of_day..date.end_of_day)
    end

    scope.order(:departure_time).limit(30)
  rescue ArgumentError
    []
  end
end