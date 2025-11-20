class Todo < ApplicationRecord
  validates :description, presence: true, length: { maximum: 10000 }
end
