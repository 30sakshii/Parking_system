json.extract! @parking, :id, :building_name, :floor_name, :vehicle_type, :status, :city_location_id

json.capacity @parking.capacity
json.booked_count @parking.booked_count
json.status @parking.availability_status
json.available_form @parking.available_form
json.price_per_day @parking.price_per_day
