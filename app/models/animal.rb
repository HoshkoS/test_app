class Animal < ApplicationRecord
  enum :sex, { male: "male", female: "female" }

  scope :age_less_than, ->(age) { where("age < ?", age) }
  scope :females, -> { female }
  scope :males, -> { male }
  scope :monkeys, -> { where(species: "monkey") }

  # Якщо види тварин в нас точно визначені, то можна обмежити species колонку через enum,
  # Але у разі "привезення" нового виду тварин, система не дозволить створити такий запис

  validates :species, :sex, presence: true
  validates :age, comparison: { greater_than_or_equal_to: 0 }
end
