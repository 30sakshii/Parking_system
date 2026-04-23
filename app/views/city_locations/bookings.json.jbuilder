json.array! @bookings do |b|
    json.id b.id
    json.user_name b.user_name
    json.vehicle_no b.vehicle_no
    json.start_date b.start_date
    json.end_date b.end_date
    json.status b.status

    json.parking do
        json.id b.parking.id
        json.building_name b.parking.building_name
    end
end