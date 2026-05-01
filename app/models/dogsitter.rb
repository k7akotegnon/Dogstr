class Dogsitter < ApplicationRecord
  # Le promeneur est lié à une ville [1].
  belongs_to :city
  # Il a plusieurs promenades et plusieurs chiens via ces promenades [2].
  has_many :strolls
  has_many :dogs, through: :strolls
end