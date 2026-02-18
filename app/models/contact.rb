class Contact < ApplicationRecord
  belongs_to :user
  belongs_to :contact_user, class_name: "User"

  validates :contact_user_id, uniqueness: { scope: :user_id }
  validate :cannot_add_self

  private

  def cannot_add_self
    if user_id == contact_user_id
      errors.add(:contact_user_id, "Δεν μπορείς να προσθέσεις τον εαυτό σου")
    end
  end
end
