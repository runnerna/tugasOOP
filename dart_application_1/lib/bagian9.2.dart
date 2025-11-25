class BudgetManager {
  final Map<String, double> _budgetPerCategory = {};        // limit
  final Map<String, double> _spentPerCategory = {};         // pengeluaran

  /// Set budget bulanan untuk kategori
  void setBudget(String category, double amount) {
    if (amount <= 0) {
      print('❌ Budget harus lebih dari 0');
      return;
    }
    _budgetPerCategory[category] = amount;
    _spentPerCategory.putIfAbsent(category, () => 0.0);

    print('✅ Budget untuk "$category" diset: \$${amount.toStringAsFixed(2)}');
  }

  /// Tambahkan pengeluaran ke kategori
  void addExpense(String category, double amount) {
    if (!_budgetPerCategory.containsKey(category)) {
      print('⚠️ Tidak ada budget untuk kategori "$category"');
      return;
    }

    _spentPerCategory[category] =
        (_spentPerCategory[category] ?? 0) + amount;

    checkBudgetStatus(category);
  }

  /// Cek status budget (warning atau limit terlampaui)
  void checkBudgetStatus(String category) {
    double limit = _budgetPerCategory[category]!;
    double spent = _spentPerCategory[category]!;

    double percent = spent / limit;

    if (percent >= 1) {
      print('🚨 Pengeluaran kategori "$category" telah melebihi budget!');
      print('   Limit: \$${limit.toStringAsFixed(2)} | Dipakai: \$${spent.toStringAsFixed(2)}');
    } else if (percent >= 0.8) {
      print('⚠️ Anda sudah memakai ${(percent * 100).toStringAsFixed(0)}% dari budget "$category".');
      print('   Sisa: \$${(limit - spent).toStringAsFixed(2)}');
    } else {
      print('💰 Pengeluaran ditambahkan. Masih aman untuk kategori "$category".');
    }
  }

  /// Generate laporan semua budget
  void generateReport() {
    print('\n📊 ==== LAPORAN BUDGET BULANAN ====');

    if (_budgetPerCategory.isEmpty) {
      print('Belum ada budget yang ditambahkan.');
      return;
    }

    _budgetPerCategory.forEach((category, limit) {
      double spent = _spentPerCategory[category] ?? 0;
      double remain = limit - spent;
      double percent = (spent / limit) * 100;

      print('\nKategori: $category');
      print('  Budget   : \$${limit.toStringAsFixed(2)}');
      print('  Dipakai  : \$${spent.toStringAsFixed(2)} (${percent.toStringAsFixed(0)}%)');
      print('  Sisa     : \$${remain.toStringAsFixed(2)}');

      if (percent >= 100) {
        print('  Status   : ❌ Melebihi budget');
      } else if (percent >= 80) {
        print('  Status   : ⚠️ Mendekati limit');
      } else {
        print('  Status   : ✔️ Aman');
      }
    });
  }
}
