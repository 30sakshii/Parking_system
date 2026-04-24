class BookingsController < ApplicationController

    def index
        @bookings = Booking.includes(:user, :parking)
        render 'index'
    end

    def show
        @booking = Booking.find(params[:id])
        render 'show'
    end

    def create
        @booking = Booking.new(booking_params)
        if @booking.save
            render json: @booking, status: :created
        else
            render json: { error: @booking.errors.full_messages}, status: :unprocessable_entity
        end
    end

    def confirm
        @booking = Booking.find(params[:id])
        if @booking.booked!
            render json: { message: "Payment successful, booking confirmed" }
        else
            render json: "Not succesfull"
        end
    end

    def cancel
        @booking = Booking.find(params[:id])
        @booking.cancelled!

        render json: { message: "Booking cancelled"}
    end

    private

    def booking_params
        params.permit(:start_date, :end_date, :status, :parking_id, :user_id)
    end

end
