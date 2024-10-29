import 'package:http/http.dart' as http;

void callAPI() async {
  
  final httpPackageURL = Uri.parse("https://www.themealdb.com/api/json/v1/1/search.php?s=Arrabiata");
  final httpResponsePackage = await http.get(httpPackageURL);
  
  if (httpResponsePackage.statusCode != 200) {
    print("Web Request Failed");
    return;
  }

  print(httpResponsePackage.body);

}
