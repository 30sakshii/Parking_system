class CityLocationsController < ApplicationController

    def index
            # @locations = CityLocation.active
            # render 'index' , status: :ok
        
            @cities = CityLocation.distinct.select(:city_name)
            render 'index', status: :ok 

    end

    def location
        @locations = CityLocation.active.where(city_name: params[:city])
        render 'location', status: :ok
    end

    def show
        @location = CityLocation.find(params[:id])
        render 'show' , status: :ok
    end

    def bookings
        @city = CityLocation.find(params[:id])

        @bookings = Booking.includes(parking: :city_location).where(city_locations: { id: @city.id})

        render json: @bookings
    end
    
 
    def create
        @location = CityLocation.new(city_location_params)
        if @location.save           
            render json: @location, status: :created
        else           
            render json: { error: @location.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def update
        @location = CityLocation.find(params[:id])
        if @location.update(city_location_params)
            render json: @location, status: :ok
        else
            render json: { error: @location.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def deactivate
        @location = CityLocation.find(params[:id])
        @location.inactive!

        render json: { message: "Location Deactivated" }, status: :ok
    end

    private

    def city_location_params
        params.permit(:city_name, :location_name, :status)
    end

end
