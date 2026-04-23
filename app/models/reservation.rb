class Reservation < ApplicationRecord
    belongs_to :user
    belongs_to :room
    validates :start_day, presence: true
    validates :end_day, presence: true
    validates :people, presence: true
    validate :start_end_check
    validates :people, numericality: { only_integer: true, greater_than_or_equal_to: 1 }


    private
    def start_end_check
        if start_time.present? && end_time.present? && start_time >= end_time
            errors.add(:end_time, "は開始日より後の日時を選択してください")
        end
    end
end
