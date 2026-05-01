class City < ApplicationRecord
  # Une ville possède plusieurs promeneurs, chiens et promenades [1].
  has_many :dogsitters
  has_many :dogs
  has_many :strolls
end