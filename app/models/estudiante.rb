class Estudiante < ApplicationRecord
  validates :nombres, :apellidos, :carrera, :carnet, :fecha_nacimiento, :edad, :celular, presence: true


  validates :edad, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 100 }, length: { maximum: 3 }



  validates :celular, format: { with: /\A[0-9]+\z/, message: "solo debe contener números" },
                      length: { minimum: 8, maximum: 15 },
                      presence: true
end
