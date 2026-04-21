class CityLocationsController < ApplicationController

    def index
        @locations = CityLocation.all
        render 'index' 
        # render json: locations, status: :ok
    end

    def show
        @location = CityLocation.find(params[:id])
        render 'show'
    end

    def edit
        @location = CityLocation.find(params[:id])
    end

    def update
        @location = CityLocation.find(params[:id])
        if @location.update(city_location_params)
            render @location
        else
            render 'edit'
        end
    end
    
    def create
        @location = CityLocation.new(city_location_params)
        if @location.save           
            render @location, status: :ok
        else           
            render 'new', status: :unprocessable_entity
        end
    end

    private

    def city_location_params
        params.permit(:city_name, :location_name, :status)
    end

end
