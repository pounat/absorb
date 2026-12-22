import 'package:http/http.dart' as http;

/// The client used to read pieces of a file on the server.
http.Client rangeClient() => http.Client();
