class User < ApplicationRecord
  has_many :bookings

  enum :role, { user: 0, admin: 1}

  enum :status, { active: 0, inactive: 1}

  validates :user_name, presence: true, format: { with: /\A[a-zA-Z]+\Z/, message: "allowed only letters" }
  validates :mob_no, presence: true, format: { with: /\A[6-9]{1}\d{9}\Z/, message: "allowed only valid number"}
  validates :email, presence: true, uniqueness: true, format: { with:  URI::MailTo::EMAIL_REGEXP, message: "enter avalid email"}
  validates :vehicle_no, presence: true, uniqueness: true, format: {  with: /\A[A-Z]{2}\d{2}[A-Z]{2}\d{4}\Z/, message: "Invalid format (e.g. MH10AB5678)" } 

  before_validation :format_data

  def format_data
    self.user_name = user_name.strip.downcase
    self.mob_no = mob_no.strip
    self.email = email.strip
    self.vehicle_no = vehicle_no.strip
  end

end
