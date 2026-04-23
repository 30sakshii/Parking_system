json.array! @bookings do |b|
    json.id b.id
    json.vehicle_no b.vehicle_no
    json.start_date b.start_date
    json.end_date b.end_date
    json.status b.status
    json.total_price b.total_price
end