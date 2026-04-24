class UsersController < ApplicationController

    def index
        @users = User.active
        render 'index', status: :ok
    end

    def show 
        @user = User.find(params[:id])
        render 'show'
    end

    def show_bookings
        @user = User.find(params[:id])
        @bookings = @user.bookings 

        render json: @bookings
    end

    def create
        @user = User.new(user_params)
        if @user.save
            render json: @user, status: :created
        else
            render json: {error: @user.errors.full_messages}, status: :unprocessable_entity
        end
    end

    def deactivate
        @user = User.find(params[:id])
        @user.inactive!

        render json: { message: "user inactivated"}
    end


    private

    def user_params
        params.permit(:user_name, :mob_no, :email, :vehicle_no)
    end
end
