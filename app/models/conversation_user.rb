class ConversationUser < ApplicationRecord
  belongs_to :conversation
  belongs_to :user

  has_many :conversation_users, dependent: :destroy
  has_many :users, through: :conversation_users
  has_many :messages, dependent: :destroy
end
