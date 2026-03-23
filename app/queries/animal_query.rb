# frozen_string_literal: true

class AnimalQuery
  def initialize(relation = Animal.all, params = {})
    @relation = relation
    @species = params[:species]
    @age_less_than = params[:age_less_than]
    @sex = params[:sex]
  end

  def call
    filtered_relation = @relation

    filtered_relation = filtered_relation.where(species: @species) if @species.present?
    filtered_relation = filtered_relation.where('age < ?', @age_less_than) if @age_less_than.present?
    filtered_relation = filtered_relation.where(sex: @sex) if @sex.present?

    filtered_relation
  end
end
