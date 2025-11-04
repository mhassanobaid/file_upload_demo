# app/models/profile.rb
class Profile < ApplicationRecord
  has_one_attached :avatar

  include FileValidations

  validates :name, presence: true
end
