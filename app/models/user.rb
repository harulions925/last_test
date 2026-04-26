class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, 
         :registerable,
         :recoverable, 
         :rememberable, 
         :validatable
  
  has_one_attached :avatar

  has_many :rooms, dependent: :destroy
  has_many :reservations, dependent: :destroy

  validates :password, presence: true, on: :create

  after_create :set_default_image

  private

  def set_default_image
    unless avatar.attached?
      avatar.attach(
        io: File.open(
          Rails.root.join(
            "app",
            "assets", 
            "images", 
            "default-avatar.png"
          )
        ), 
        filename: "default-avatar.png", 
        content_type: "image/png"
      )
    end
  end
end
