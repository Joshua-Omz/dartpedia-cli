import 'dart:io';
import 'package:http/http.dart' as http; // Add this line

void main(List<String> arguments) {
  const version = '0.0.1';
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else if (arguments.first == 'wikipedia') {
    // Add this new block:
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(inputArgs);
  } else {
    printUsage();
  }
}

void printUsage() {
  // Add this new function
  print(
    "The following commands are valid: 'help', 'version', 'wikipedia <ARTICLE-TITLE>'",
  );
}

void searchWikipedia(List<String>? arguments) async {
  final String? articleTitle;
  // checking if the argument that will potentially be inhereted from the main function
  if (arguments == null || arguments.isEmpty) {
    print("please provide and article title");
    final inputFromStdin = stdin.readLineSync();

    // setting the standard input for the cli and setting a null safety net
    if (inputFromStdin == null || inputFromStdin.isEmpty) {
      print("No article provided .... Exiting ");
      return;
    }
    // setting the input that will be prompted mid compilation to be the articleTitile
    articleTitle = inputFromStdin;
  }
  // in this case we will just use the argument inhereted directly from the main ,where it would be called
  else {
    articleTitle = arguments.join(' ');
  }
  final articleContent = await getWiki(articleTitle);
  
  print('Here ya go!');
  print('(Pretend this is an article about "$articleContent")');
}

Future<String> getWiki(String articleTitle) async {
  final url = Uri.http(
    'en.wikipedia.org',
    '/api/rest_v1/page/summary/$articleTitle',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return response.body;
  }
  return 'Error: Failed to fetch article "$articleTitle". Status code: ${response.statusCode}';
}
