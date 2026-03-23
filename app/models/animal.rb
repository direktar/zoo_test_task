class Animal < ApplicationRecord
  scope :monkeys, -> { where(species: 'monkey') }
  scope :age_less_than, ->(age) { where('age < ?', age) }
  scope :males, -> { where(sex: 'male') }
end
