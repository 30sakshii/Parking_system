class ParkingsController < ApplicationController

  def index  

    @parkings = Parking.joins(:city_location).where(city_locations: {status: :active}).where(status: :active)
    # @parkings = Parking.includes(:city_location).where(city_locations: {status: :active}).where(status: :active)

    if params[:city].present?
        @parkings = @parkings.where(city_locations: {city_name: params[:city]})
        
    end

    if params[:location].present?
        @parkings = @parkings.where(city_locations: {location_name: params[:location]})
        
    end

    if params[:vehicle_type].present?
        @parkings = @parkings.where(vehicle_type: params[:vehicle_type])

    end

    render 'index'
  end

  def show
    @parking = Parking.find(params[:id])
    render 'show'
  end

  def create
    @parking = Parking.new(parking_params)
    if @parking.save
        render json: @parking, status: :created
    else
        render json: { error: @parking.errors.full_messages }, status: :unprocessable_entity
    end

  end

  def deactivate
    @parking = Parking.find(params[:id])
    @parking.inactive!

    render json: { message: "Deactivated parking"}
  end

  private

  def parking_params
    params.permit(:building_name, :floor_name, :vehicle_type, :city_location_id)
  end
end
