json.array! @bookings do |b|
    json.extract! b, :id,  :start_date, :end_date , :parking_id, :user_id

    json.total_price b.total_price
    json.user_name b.user.user_name
    json.vehicle_no b.user.vehicle_no
end