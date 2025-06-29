class RecipesController < ApplicationController
  def index
    recipes = Recipes.all
    render json: recipes
  end

  def show
    recipe = Recipe.find(params[:id])
    render json: recipe
    rescue ActiveRecord::RecordNotFound 
    render json: {error: "Recipe not found"}, status: :not_found
  end

  def create
   recipe = Recipe.new(recipe_params)

    if recipe.save
      render json: recipe, status: :created
    else
      render json: { errors: recipe.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def recipe_params
    params.require(:recipe).permit(:title, :instructions, :user_id)
  end
end
