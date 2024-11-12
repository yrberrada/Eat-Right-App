class ApiStringBuilderModel {

  String baseApiCallString = 'https://www.themealdb.com/api/json/v1/1/';

  String keywordSearch(String keyword) {
    return baseApiCallString + 'search.php?s=' + keyword;
  }

  String letterSearch(String letter) {
    return baseApiCallString + 'search.php?f=' + letter;
  }

  String idSearch(int ID) {
    return baseApiCallString + 'lookup.php?i=' + ID.toString();
  }
}