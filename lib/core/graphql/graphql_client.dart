import 'package:graphql/client.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

GraphQLClient createGraphClient({required FlutterSecureStorage storage}) {
  final httpLink = HttpLink(
    'https://internship-social-media.purrweb.net/graphql',
  );

  final authLink = AuthLink(
    getToken: () async {
      final token = await storage.read(key: 'access_token');
      return token != null ? 'Bearer $token' : null;
    },
  );
  

  final link = authLink.concat(httpLink);

  return GraphQLClient(
    cache: GraphQLCache(store: InMemoryStore()),
    link: link,
  );
}
