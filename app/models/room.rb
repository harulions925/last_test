class Room < ApplicationRecord
    validates :name, presence: true
    validates :introduction, presence: true
    validates :price, presence: true
    validates :address, presence: true
    validates :price, numericality: { only_integer: true, greater_than_or_equal_to: 1 }

    belong_to :user
    has_many :reservations
end
