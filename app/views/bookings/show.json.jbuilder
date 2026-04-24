json.extract! @booking,  :id,  :start_date, :end_date , :parking_id, :user_id

json.total_price @booking.total_price
json.user_name @booking.user.user_name
json.vehicle_no @booking.user.vehicle_no
    