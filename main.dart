import 'package:flutter/material.dart';

void main() => runApp(const AMWalletApp());

const gold = Color(0xFFD6B46A);
const navy = Color(0xFF101827);
const panel = Color(0xFF1A2638);

class AMWalletApp extends StatelessWidget {
  const AMWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AM Wallet',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: navy,
        colorScheme: const ColorScheme.dark(primary: gold, secondary: gold, surface: panel),
        appBarTheme: const AppBarTheme(backgroundColor: navy, foregroundColor: Colors.white, elevation: 0),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: panel,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: gold)),
        ),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;
  final promoController = TextEditingController();
  final amountController = TextEditingController();
  final addressController = TextEditingController();
  String network = 'TRC20';
  String notice = 'نسخه نمایشی؛ هنوز به سرور یا شبکه بلاک‌چین متصل نیست.';

  @override
  void dispose() {
    promoController.dispose();
    amountController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [dashboard(), promoPage(), withdrawPage(), historyPage()];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Row(children: [Icon(Icons.account_balance_wallet, color: gold), SizedBox(width: 10), Text('AM WALLET', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2))])),
        body: SafeArea(child: pages[index]),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: gold.withOpacity(.18),
          selectedIndex: index,
          onDestinationSelected: (v) => setState(() => index = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
            NavigationDestination(icon: Icon(Icons.confirmation_number_outlined), label: 'کد پرومو'),
            NavigationDestination(icon: Icon(Icons.outbox_outlined), label: 'برداشت'),
            NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'تاریخچه'),
          ],
        ),
      ),
    );
  }

  Widget dashboard() => ListView(padding: const EdgeInsets.all(20), children: [
    const SizedBox(height: 8),
    const Text('کیف پول شما', style: TextStyle(color: Colors.white70, fontSize: 16)),
    const SizedBox(height: 12),
    Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF26364D), Color(0xFF172235)]), borderRadius: BorderRadius.circular(22), border: Border.all(color: gold.withOpacity(.45))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('موجودی قابل نمایش', style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 8),
      const Text('0.00 USDT', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: gold)),
      const SizedBox(height: 8),
      const Text('موجودی واقعی پس از اتصال امن به سرور نمایش داده می‌شود.', style: TextStyle(color: Colors.white60, fontSize: 12)),
    ])),
    const SizedBox(height: 20),
    Row(children: [Expanded(child: actionCard(Icons.confirmation_number, 'ثبت کد پرومو', () => setState(() => index = 1))), const SizedBox(width: 12), Expanded(child: actionCard(Icons.outbox, 'درخواست برداشت', () => setState(() => index = 2)))]),
    const SizedBox(height: 22),
    const Text('شبکه‌های برداشت', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    const Wrap(spacing: 8, children: [Chip(label: Text('TRC20'))]),
    const SizedBox(height: 16),
    infoBanner(),
  ]);

  Widget actionCard(IconData icon, String title, VoidCallback onTap) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)), child: Column(children: [Icon(icon, color: gold, size: 28), const SizedBox(height: 8), Text(title, style: const TextStyle(fontWeight: FontWeight.w600))])));

  Widget promoPage() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('فعال‌سازی کد پرومو', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    const Text('کد معتبر را وارد کنید تا پس از تأیید سرور، اعتبار به حساب شما افزوده شود.', style: TextStyle(color: Colors.white70)),
    const SizedBox(height: 22),
    TextField(controller: promoController, textCapitalization: TextCapitalization.characters, decoration: const InputDecoration(labelText: 'کد پرومو', prefixIcon: Icon(Icons.confirmation_number_outlined))),
    const SizedBox(height: 14),
    FilledButton(onPressed: () => setState(() => notice = 'اتصال سرور هنوز انجام نشده است؛ هیچ اعتباری اضافه نشد.'), child: const Text('بررسی کد')),
    const SizedBox(height: 18), infoBanner(),
  ]);

  Widget withdrawPage() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('درخواست برداشت', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    const Text('پرداخت خودکار فقط پس از تکمیل احراز هویت، کنترل ریسک، تأمین خزانه و ممیزی فعال خواهد شد.', style: TextStyle(color: Colors.white70)),
    const SizedBox(height: 20),
    DropdownButtonFormField<String>(value: network, decoration: const InputDecoration(labelText: 'شبکه'), items: const [DropdownMenuItem(value: 'TRC20', child: Text('TRC20'))], onChanged: (v) => setState(() => network = v ?? 'TRC20')),
    const SizedBox(height: 14),
    TextField(controller: addressController, decoration: const InputDecoration(labelText: 'آدرس مقصد', prefixIcon: Icon(Icons.account_balance_wallet_outlined))),
    const SizedBox(height: 14),
    TextField(controller: amountController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'مبلغ USDT', prefixIcon: Icon(Icons.payments_outlined))),
    const SizedBox(height: 14),
    FilledButton(onPressed: () => setState(() => notice = 'برداشت در نسخه نمایشی ثبت نمی‌شود و هیچ تراکنشی ارسال نشده است.'), child: const Text('ادامه درخواست')),
    const SizedBox(height: 18), infoBanner(),
  ]);

  Widget historyPage() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('تاریخچه فعالیت‌ها', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)), child: const Column(children: [Icon(Icons.receipt_long, color: gold, size: 36), SizedBox(height: 10), Text('هنوز فعالیتی ثبت نشده است'), SizedBox(height: 5), Text('سوابق معتبر پس از اتصال به سرور نمایش داده می‌شوند.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60, fontSize: 12))])),
    const SizedBox(height: 18), infoBanner(),
  ]);

  Widget infoBanner() => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: gold.withOpacity(.10), borderRadius: BorderRadius.circular(14), border: Border.all(color: gold.withOpacity(.35))), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.info_outline, color: gold), const SizedBox(width: 10), Expanded(child: Text(notice, style: const TextStyle(fontSize: 12, color: Colors.white70)))]));
}
