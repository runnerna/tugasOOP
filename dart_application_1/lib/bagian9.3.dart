// =====================
//  MODEL USER
// =====================
class User {
  final String username;
  final String password;

  User({required this.username, required this.password});
}

// =====================
//  USER MANAGER
// =====================
class UserManager {
  final List<User> _users = [];
  User? _loggedInUser;

  void register(String username, String password) {
    if (_users.any((u) => u.username == username)) {
      throw Exception("Username sudah digunakan.");
    }
    _users.add(User(username: username, password: password));
  }

  bool login(String username, String password) {
    final user = _users.firstWhere(
      (u) => u.username == username && u.password == password,
      orElse: () => User(username: "", password: ""),
    );

    if (user.username.isNotEmpty) {
      _loggedInUser = user;
      return true;
    }
    return false;
  }

  void logout() {
    _loggedInUser = null;
  }

  User? get currentUser => _loggedInUser;
}

// =====================
//  MODEL EXPENSE
// =====================
class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });
}

// =====================
//  EXPENSE MANAGER PER USER
// =====================
class MultiUserExpenseManager {
  final Map<String, List<Expense>> _userExpenses = {};

  void addExpense(String username, Expense expense) {
    _userExpenses.putIfAbsent(username, () => []);
    _userExpenses[username]!.add(expense);
  }

  List<Expense> getUserExpenses(String username) {
    return _userExpenses[username] ?? [];
  }

  double getTotalForUser(String username) {
    return getUserExpenses(username)
        .fold(0, (sum, item) => sum + item.amount);
  }
}

// =====================
//  USER PROFILE
// =====================
class UserProfile {
  String username;
  String theme; // light, dark
  bool notifications;

  UserProfile({
    required this.username,
    this.theme = "light",
    this.notifications = true,
  });
}

class UserProfileManager {
  final Map<String, UserProfile> _profiles = {};

  void createProfile(String username) {
    _profiles[username] = UserProfile(username: username);
  }

  UserProfile? getProfile(String username) => _profiles[username];

  void updateTheme(String username, String theme) {
    if (_profiles.containsKey(username)) {
      _profiles[username]!.theme = theme;
    }
  }

  void updateNotifications(String username, bool value) {
    if (_profiles.containsKey(username)) {
      _profiles[username]!.notifications = value;
    }
  }
}

// =====================
//  MAIN PROGRAM (CONTOH PENGGUNAAN)
// =====================
void main() {
  final userManager = UserManager();
  final expenseManager = MultiUserExpenseManager();
  final profileManager = UserProfileManager();

  // Registrasi user
  userManager.register("ana", "1234");
  userManager.register("apid", "abcd");

  // ==== LOGIN ANA ====
  if (userManager.login("ana", "1234")) {
    print("Ana berhasil login!");

    profileManager.createProfile("ana");

    expenseManager.addExpense(
      "ana",
      Expense(
        description: "Beli roti",
        amount: 15000,
        category: "Makanan",
        date: DateTime.now(),
      ),
    );
  }

  // ==== LOGIN APID ====
  if (userManager.login("apid", "abcd")) {
    print("Apid berhasil login!");

    profileManager.createProfile("apid");

    expenseManager.addExpense(
      "apid",
      Expense(
        description: "Isi bensin",
        amount: 50000,
        category: "Transportasi",
        date: DateTime.now(),
      ),
    );
  }

  print("\n=== TOTAL PENGELUARAN ===");
  print("Ana: Rp ${expenseManager.getTotalForUser("ana")}");
  print("Apid: Rp ${expenseManager.getTotalForUser("apid")}");
}
