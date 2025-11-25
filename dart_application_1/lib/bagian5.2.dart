class Expense {
  String description;
  double amount;
  String category;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
  });

  double getAmountRounded() {
    return amount.roundToDouble();
  }

  double getDailyAverage(int days) {
    if (days <= 0) return 0;
    return amount / days;
  }

  double projectedYearly() {
    return amount * 12;
  }

  // Format manual sederhana
  String getFormattedAmount() {
    return 'Rp${amount.toStringAsFixed(2)}';
  }
}

void main() {
  var subscription = Expense(
    description: 'Netflix',
    amount: 159000,
    category: 'Hiburan',
  );

  print('Jumlah: ${subscription.getFormattedAmount()}');
  print('Dibulatkan: Rp${subscription.getAmountRounded().toStringAsFixed(0)}');
  print('Rata-rata harian (30 hari): Rp${subscription.getDailyAverage(30).toStringAsFixed(2)}');
  print('Proyeksi tahunan: Rp${subscription.projectedYearly().toStringAsFixed(2)}');
}
