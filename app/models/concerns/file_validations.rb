# app/models/concerns/file_validations.rb
module FileValidations
  extend ActiveSupport::Concern

  included do
    validate :acceptable_avatar
  end

  def acceptable_avatar
    return unless avatar.attached?

    unless avatar.byte_size <= 1.megabyte
      errors.add(:avatar, "is too big (max 1MB allowed)")
    end

    acceptable_types = ["image/jpeg", "image/png"]
    unless acceptable_types.include?(avatar.content_type)
      errors.add(:avatar, "must be a JPEG or PNG")
    end
  end
end
