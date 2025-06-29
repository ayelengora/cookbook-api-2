class MealDbService
  include HTTParty
  base_uri 'https://www.themealdb.com/api/json/v1/1'

  def search_by_name(name)
    response = self.class.get('/search.php', query: { s: name })
    response.parsed_response['meals'] || []
  end

  def search_by_ingredient(ingredient)
    response = self.class.get('/filter.php', query: { i: ingredient })
    response.parsed_response['meals'] || []
  end

  def lookup_by_id(id)
    response = self.class.get('/lookup.php', query: { i: id })
    response.parsed_response['meals']&.first
  end
end
