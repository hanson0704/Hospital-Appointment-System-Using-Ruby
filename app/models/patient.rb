class Patient < ApplicationRecord
  belongs_to :user
  has_many   :appointments, dependent: :destroy
  has_many   :doctors, through: :appointments

  validates :gender, inclusion: { in: %w[Male Female Other] }, allow_blank: true
  validates :blood_group,
            inclusion: { in: %w[A+ A- B+ B- O+ O- AB+ AB-] },
            allow_blank: true

  def full_name
    user.name
  end

  def email
    user.email
  end

  def age
    return nil unless date_of_birth
    ((Date.today - date_of_birth) / 365.25).floor
  end
end
