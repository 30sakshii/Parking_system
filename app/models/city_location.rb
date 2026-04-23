class CityLocation < ApplicationRecord
    has_many :parkings, dependent: :destroy

    enum :status, { active: 0 , inactive: 1}

    before_validation :format_data
    
    validates :city_name, presence: true, format: { with: /\A[a-zA-Z]+\Z/, message: "allowed only letters"}
    validates :location_name, presence: true, format: { with: /\A[a-zA-Z]+\Z/, message: "allowed only letters"}

    validates :location_name, uniqueness: {scope: :city_name, case_sensitive: false}
    
    
    validate :city_location_not_same

    def format_data
        self.city_name = city_name.strip.capitalize
        self.location_name = location_name.strip.capitalize
    end

    def city_location_not_same
       if city_name == location_name
        errors.add(:base, "city_name and location_name must be different")
       end
    end

end
