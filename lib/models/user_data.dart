// Accounts created on the Sign Up screen (email -> password / name)

// The current user. Any screen can read or change these.
String userName = 'Guest';
String userEmail = 'guest@todo.app';

// Gives initials from the name: "Adoniyas Mita" -> "AM"
String get userInitials {
  final words =
      userName.trim().split(' ').where((word) => word.isNotEmpty).toList();

  if (words.isEmpty) return '?';
  if (words.length == 1) return words[0][0].toUpperCase();

  return (words[0][0] + words[1][0]).toUpperCase();
}

// Goes back to the default guest details
void resetUser() {
  userName = 'Guest';
  userEmail = 'guest@todo.app';
}
