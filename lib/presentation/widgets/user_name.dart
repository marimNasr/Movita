import 'package:flutter/material.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/TMDB_user.dart';
import 'package:movita/domain/models/auth_models/user.dart';

// a simple function that takes a username string and returns a Text widget displaying the username
// only the first name is displayed if it contains spaces
// it greets the user with "Hello, [First Name]!" or "Hello!" if username is null or empty and only if grreting argu is not null
// it takes User class object  or tmdbUser class object and extracts the name property from it
Widget CustomizedUserName(
  BuildContext context, {
  User? user,
  TmdbUser? tmdbUser,
  String? greeting,
}) {
  if (greeting == null) {
    return Text("Hello!", style: Theme.of(context).textTheme.displayMedium);
  } else {
    if (user != null && user.name.isNotEmpty) {
      String firstName = user.name.split(' ').first;
      return Text(
        '$greeting, $firstName!',
        style: Theme.of(context).textTheme.displayMedium,
      );
    } else if (tmdbUser != null && tmdbUser.name.isNotEmpty) {
      String firstName = tmdbUser.name.split(' ').first;
      return Text(
        '$greeting, $firstName!',
        style: Theme.of(context).textTheme.displayMedium,
      );
    }
  }
  return Text("Hello!", style: Theme.of(context).textTheme.displayMedium);
}
