import 'package:graphql/client.dart';

GraphQLClient createGraphClient({String? token}) {
  final httpLink = HttpLink(
    'https://internship-social-media.purrweb.net/graphql',
  );

  if (token == null) {
    return GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()),
      link: httpLink,
    );
  } else {
    final authLink = AuthLink(getToken: () async => 'Bearer $token');

    final link = authLink.concat(httpLink);
    return GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()),
      link: link,
    );
  }
}
