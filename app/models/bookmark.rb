class Bookmark < ApplicationRecord
  # Associations
  belongs_to :movie
  belongs_to :list

  # Validations
  validates :comment, length: { minimum: 6 }, presence: true
  validates :list, uniqueness: { scope: :movie }

  # scope = il ne peux pas y avoir 2 fois le même fildans une liste
end
