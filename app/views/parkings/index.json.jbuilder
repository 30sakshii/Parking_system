json.array! @parkings do |p|
    json.extract! p, :id, :building_name, :floor_name, :vehicle_type
    
    json.capacity p.capacity
    json.booked_count p.booked_count
    json.status p.availability_status
    json.available_form p.available_form
end