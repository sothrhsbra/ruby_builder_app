class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable,
         :omniauthable, omniauth_providers: [ :google_oauth2, :facebook ]
  has_many :posts, dependent: :destroy
  has_many :contacts
  has_many :added_contacts, through: :contacts, source: :contact_user
  has_many :conversation_users
  has_many :conversations, through: :conversation_users
  validates :name, presence: true
  has_many :notifications


  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_create do |user|
      user.email = auth.info.email
      user.password = Devise.friendly_token[0, 20]
      user.name = auth.info.name
    end
  end
end
