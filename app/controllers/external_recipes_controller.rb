class ExternalRecipesController < ApplicationController
  def index
    query = params[:q]
    if query.blank?
      render json: { error: "Missing search term" }, status: :bad_request
      return
    end

    recipes = MealDbService.new.search_by_ingredient(query)
    render json: recipes
  end

  def show
    id = params[:id]
    recipe = MealDbService.new.lookup_by_id(id)
    if recipe
      render json: recipe
    else
      render json: { error: "Recipe not found" }, status: :not_found
    end
  end
end

