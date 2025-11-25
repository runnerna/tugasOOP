abstract class PaymentMethod {
  String get name;
  String get icon;
  void processPayment(double amount);
  void showReceipt(double amount) {
    print('--- Struk Pembayaran ---');
    print('Metode: $name');
    print('Jumlah: \$$amount');
    print('Status: Berhasil ✔️');
  }
}

abstract class Refundable {
  bool canRefund();
  void processRefund(double amount);
}

class CreditCard extends PaymentMethod implements Refundable {
  final String cardNumber;
  final String cardHolder;
  final List<double> transactions = [];

  CreditCard({
    required this.cardNumber,
    required this.cardHolder,
  });

  @override
  String get name => 'Kartu Kredit';

  @override
  String get icon => '💳';

  @override
  void processPayment(double amount) {
    transactions.add(amount);
    print('$icon Mendebet \$${amount.toStringAsFixed(2)}');
    showReceipt(amount);
  }

  double get balancePaid => transactions.fold(0.0, (s, v) => s + v);

  @override
  bool canRefund() {
    return balancePaid > 0.0;
  }

  @override
  void processRefund(double amount) {
    if (!canRefund()) {
      print('❌ Tidak ada transaksi untuk direfund');
      return;
    }
    if (amount <= 0) {
      print('❌ Jumlah refund harus > 0');
      return;
    }
    if (amount > balancePaid) {
      print('❌ Tidak dapat refund lebih besar dari total pembayaran (\$${balancePaid.toStringAsFixed(2)})');
      return;
    }
    transactions.add(-amount); // catat refund sebagai negatif
    print('🔄 Memproses refund \$${amount.toStringAsFixed(2)}');
    print('   Refund akan muncul dalam 3–5 hari kerja');
  }
}

class Cash extends PaymentMethod {
  @override
  String get name => 'Tunai';

  @override
  String get icon => '💵';

  @override
  void processPayment(double amount) {
    print('$icon Pembayaran tunai: \$${amount.toStringAsFixed(2)}');
    showReceipt(amount);
  }
}

void main() {
  // deklarasi sebagai CreditCard -> langsung bisa panggil processRefund
  var card = CreditCard(
    cardNumber: '4532123456789012',
    cardHolder: 'John Doe',
  );

  card.processPayment(100.0);
  // aman: card sudah bertipe CreditCard/Refundable
  card.processRefund(50.0);

  var cash = Cash();
  cash.processPayment(50.0);

  // tidak bisa refund tunai
  if (cash is Refundable) {
    (cash as Refundable).processRefund(25.0);
  } else {
    print('❌ Pembayaran tunai tidak dapat direfund');
  }
}
