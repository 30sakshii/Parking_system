json.array! @bookings do |b|
    json.extract! b, :id,  :start_date, :end_date , :parking_id, :user_id
end