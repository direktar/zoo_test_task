# frozen_string_literal: true

class AnimalFilterService
  include ApplicationService
  include Dry::Monads[:result]

  def initialize(params = {})
    @params = params
  end

  def call
    animals = AnimalQuery.new(Animal.all, @params).call
    Success(animals)
  rescue StandardError => e
    Failure(e.message)
  end
end
