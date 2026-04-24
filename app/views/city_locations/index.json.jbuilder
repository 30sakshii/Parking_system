json.array! @cities do |loc|
    json.extract! loc,  :city_name

end


 # json.partial! 'sakshi', city_location: loc 

    # sakshi = partial file name