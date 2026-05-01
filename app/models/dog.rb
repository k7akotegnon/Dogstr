class Dog < ApplicationRecord
  # Le chien est rattaché à une ville [1].
  belongs_to :city
  # Il a plusieurs promenades et plusieurs promeneurs via ces promenades [2].
  has_many :strolls
  has_many :dogsitters, through: :strolls
end