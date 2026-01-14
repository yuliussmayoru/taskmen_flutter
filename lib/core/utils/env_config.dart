import 'package:flutter_dotenv/flutter_dotenv.dart';

final baseUrl = dotenv.get('BASE_URL');
final tokenPrefsKey = dotenv.get('TOKEN_KEY');
final roleTypePrefsKey = dotenv.get('ROLE_TYPE_KEY');
