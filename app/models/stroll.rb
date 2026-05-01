class Stroll < ApplicationRecord
  # La promenade est l'élément qui fait le lien entre tout le monde [2].
  belongs_to :dogsitter
  belongs_to :dog
  belongs_to :city
end