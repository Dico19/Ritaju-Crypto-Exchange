import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Dummy model untuk coin
class CryptoCoin {
  final String symbol;
  final String name;
  final double priceUsd;
  final double change24h;
  final double holdings;

  CryptoCoin({
    required this.symbol,
    required this.name,
    required this.priceUsd,
    required this.change24h,
    required this.holdings,
  });
}

/// Service dummy sebagai sumber data
class CryptoService {
  static final List<CryptoCoin> coins = [
    CryptoCoin(
      symbol: "BTC",
      name: "Bitcoin",
      priceUsd: 68000,
      change24h: 2.5,
      holdings: 0.015,
    ),
    CryptoCoin(
      symbol: "ETH",
      name: "Ethereum",
      priceUsd: 3500,
      change24h: -1.2,
      holdings: 0.5,
    ),
    CryptoCoin(
      symbol: "SOL",
      name: "Solana",
      priceUsd: 180,
      change24h: 4.8,
      holdings: 10,
    ),
    CryptoCoin(
      symbol: "DOGE",
      name: "Dogecoin",
      priceUsd: 0.25,
      change24h: 10.2,
      holdings: 1000,
    ),
  ];

  static double get totalPortfolioValueUsd {
    double total = 0;
    for (final c in coins) {
      total += c.priceUsd * c.holdings;
    }
    return total;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseDark = ThemeData.dark();

    return MaterialApp(
      title: 'Crypto Exchange Modern',
      debugShowCheckedModeBanner: false,
      theme: baseDark.copyWith(
        colorScheme: baseDark.colorScheme.copyWith(
          primary: const Color(0xFF6366F1),
          secondary: const Color(0xFF22C55E),
        ),
        scaffoldBackgroundColor: const Color(0xFF050816),
        cardColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
        ),
        useMaterial3: false,
      ),
      initialRoute: "/login",
      routes: {
        "/login": (context) => const LoginScreen(),
        "/main": (context) => const MainShell(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == CoinDetailScreen.routeName) {
          final coin = settings.arguments as CryptoCoin;
          return MaterialPageRoute(
            builder: (_) => CoinDetailScreen(coin: coin),
          );
        }
        if (settings.name == TradeScreen.routeName) {
          final coin = settings.arguments as CryptoCoin;
          return MaterialPageRoute(builder: (_) => TradeScreen(coin: coin));
        }
        return null;
      },
    );
  }
}

//////////////////////////////////////////////////////
// 1. LOGIN SCREEN
//////////////////////////////////////////////////////

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  void _onLogin() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    Future.delayed(const Duration(seconds: 1), () {
      setState(() => _isLoading = false);
      Navigator.pushReplacementNamed(context, "/main");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF020617), Color(0xFF1E293B)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0B1120), Color(0xFF020617)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.currency_bitcoin,
                          size: 64,
                          color: Color(0xFFFACC15),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Ritaju Crypto",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Sign in to start trading",
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return "Email wajib diisi";
                            }
                            if (!v.contains("@")) return "Email tidak valid";
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: "Password",
                            prefixIcon: Icon(Icons.lock_outline),
                          ),
                          validator: (v) {
                            if (v == null || v.length < 4) {
                              return "Minimal 4 karakter";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            onPressed: _isLoading ? null : _onLogin,
                            child: _isLoading
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text("Masuk"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////
// 2. MAIN SHELL – 5 TAB
//////////////////////////////////////////////////////

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  final List<String> _titles = const [
    "Dashboard",
    "Market",
    "Trade",
    "Portfolio",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      const DashboardTab(),
      const MarketTab(),
      const TradeTab(),
      const PortfolioTab(),
      const ProfileTab(),
    ];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(_titles[_index]),
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF020617), Color(0xFF111827)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: screens[_index],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF020617).withOpacity(0.95),
          border: const Border(
            top: BorderSide(color: Color(0xFF1E293B), width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          selectedFontSize: 11,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.space_dashboard_outlined),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.show_chart),
              label: "Market",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_horiz_rounded),
              label: "Trade",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: "Portfolio",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// TAB 1 – DASHBOARD
//////////////////////////////////////////////////////

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final total = CryptoService.totalPortfolioValueUsd;
    final coins = CryptoService.coins;

    final topMovers = [...coins]
      ..sort((a, b) => b.change24h.compareTo(a.change24h));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total Balance",
                  style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
                ),
                const SizedBox(height: 6),
                Text(
                  "\$${total.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _PillChip(
                      icon: Icons.add_rounded,
                      label: "Deposit",
                      onTap: () {},
                    ),
                    const SizedBox(width: 8),
                    _PillChip(
                      icon: Icons.arrow_upward_rounded,
                      label: "Withdraw",
                      onTap: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Top Movers",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade200,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 120,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: topMovers.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final c = topMovers[index];
                return _GlassCard(
                  width: 150,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.symbol,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        c.name,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "\$${c.priceUsd.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${c.change24h.toStringAsFixed(2)}%",
                        style: TextStyle(
                          fontSize: 12,
                          color: c.change24h >= 0
                              ? const Color(0xFF22C55E)
                              : const Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          const _HoldingsPreview(),
        ],
      ),
    );
  }
}

class _HoldingsPreview extends StatelessWidget {
  const _HoldingsPreview();

  @override
  Widget build(BuildContext context) {
    final coins = CryptoService.coins;

    return _GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your Holdings",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade200,
            ),
          ),
          const SizedBox(height: 8),
          ...coins.map((c) {
            final value = c.priceUsd * c.holdings;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    child: Text(
                      c.symbol.substring(0, 2),
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "${c.symbol} • ${c.holdings.toStringAsFixed(4)}",
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Text(
                    "\$${value.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////
// TAB 2 – MARKET
//////////////////////////////////////////////////////

class MarketTab extends StatefulWidget {
  const MarketTab({super.key});

  @override
  State<MarketTab> createState() => _MarketTabState();
}

class _MarketTabState extends State<MarketTab> {
  String _search = "";

  @override
  Widget build(BuildContext context) {
    final coins = CryptoService.coins.where((c) {
      final q = _search.toLowerCase();
      return c.name.toLowerCase().contains(q) ||
          c.symbol.toLowerCase().contains(q);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search BTC, ETH, SOL...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: const Color(0xFF020617),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(999),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (v) => setState(() => _search = v),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: coins.length,
            separatorBuilder: (_, __) =>
                const Divider(height: 0, color: Color(0xFF1F2937)),
            itemBuilder: (context, index) {
              final coin = coins[index];
              final price = coin.priceUsd.toStringAsFixed(2);
              final change = coin.change24h;
              final holdingsValue = coin.holdings * coin.priceUsd;

              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFF1E293B),
                  child: Text(
                    coin.symbol.substring(0, 2),
                    style: const TextStyle(fontSize: 11),
                  ),
                ),
                title: Text(
                  coin.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  "${coin.symbol} • Holdings: ${coin.holdings.toStringAsFixed(4)}",
                  style: TextStyle(color: Colors.grey.shade400, fontSize: 11),
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "\$$price",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${change.toStringAsFixed(2)}%",
                      style: TextStyle(
                        fontSize: 11,
                        color: change >= 0
                            ? const Color(0xFF22C55E)
                            : const Color(0xFFEF4444),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "≈ \$${holdingsValue.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    CoinDetailScreen.routeName,
                    arguments: coin,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////////////
// TAB 3 – QUICK TRADE
//////////////////////////////////////////////////////

class TradeTab extends StatefulWidget {
  const TradeTab({super.key});

  @override
  State<TradeTab> createState() => _TradeTabState();
}

class _TradeTabState extends State<TradeTab> {
  CryptoCoin _selected = CryptoService.coins.first;
  final TextEditingController _amountController = TextEditingController();
  bool _isBuy = true;

  double get _amount {
    final text = _amountController.text.replaceAll(",", ".");
    return double.tryParse(text) ?? 0;
  }

  void _onConfirm() {
    final amount = _amount;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Jumlah harus lebih dari 0")),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF020617),
        title: const Text("Order Dibuat"),
        content: Text(
          "${_isBuy ? "BUY" : "SELL"} ${amount.toStringAsFixed(6)} ${_selected.symbol}\n"
          "Total: \$${(amount * _selected.priceUsd).toStringAsFixed(2)} (dummy)",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _GlassCard(
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ToggleButtons(
              isSelected: [_isBuy, !_isBuy],
              onPressed: (i) => setState(() => _isBuy = i == 0),
              borderRadius: BorderRadius.circular(999),
              constraints: const BoxConstraints(minHeight: 36, minWidth: 90),
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text("BUY"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text("SELL"),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<CryptoCoin>(
              dropdownColor: const Color(0xFF020617),
              value: _selected,
              decoration: const InputDecoration(labelText: "Select Coin"),
              items: CryptoService.coins
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text("${c.symbol} • ${c.name}"),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _selected = v);
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: "Jumlah ${_selected.symbol}",
                suffixText: _selected.symbol,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "Total: \$${(_amount * _selected.priceUsd).toStringAsFixed(2)}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onConfirm,
                child: Text(_isBuy ? "Konfirmasi BUY" : "Konfirmasi SELL"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// TAB 4 – PORTFOLIO
//////////////////////////////////////////////////////

class PortfolioTab extends StatelessWidget {
  const PortfolioTab({super.key});

  @override
  Widget build(BuildContext context) {
    final coins = CryptoService.coins;
    final total = CryptoService.totalPortfolioValueUsd;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total Portfolio",
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade400),
                ),
                const SizedBox(height: 6),
                Text(
                  "\$${total.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Dummy data (belum terhubung API)",
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _GlassCard(
              child: ListView.separated(
                itemCount: coins.length,
                separatorBuilder: (_, __) =>
                    const Divider(height: 0, color: Color(0xFF1F2937)),
                itemBuilder: (context, index) {
                  final coin = coins[index];
                  final value = coin.priceUsd * coin.holdings;
                  final percentage = total == 0 ? 0 : (value / total) * 100;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF1E293B),
                      child: Text(
                        coin.symbol.substring(0, 2),
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                    title: Text(
                      "${coin.symbol} • ${coin.name}",
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      "${coin.holdings.toStringAsFixed(6)} ${coin.symbol}",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade400,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "\$${value.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "${percentage.toStringAsFixed(1)}%",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////
// TAB 5 – PROFILE / SETTINGS
//////////////////////////////////////////////////////

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _GlassCard(
          child: Row(
            children: [
              const CircleAvatar(radius: 26, child: Icon(Icons.person)),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Trader Demo",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  Text(
                    "demo@ritaju.dev",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _GlassCard(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.palette_outlined),
                title: const Text("Theme"),
                subtitle: const Text("Dark (default)"),
                onTap: () {},
              ),
              const Divider(height: 0),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text("About App"),
                subtitle: const Text("Flutter Crypto Exchange UI"),
                onTap: () {},
              ),
              const Divider(height: 0),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    "/login",
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

//////////////////////////////////////////////////////
// DETAIL COIN & TRADE PER COIN (ROUTE TERPISAH)
//////////////////////////////////////////////////////

class CoinDetailScreen extends StatelessWidget {
  static const String routeName = "/coin-detail";

  final CryptoCoin coin;

  const CoinDetailScreen({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final holdingsValue = coin.holdings * coin.priceUsd;

    return Scaffold(
      appBar: AppBar(title: Text("${coin.name} (${coin.symbol})")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF020617), Color(0xFF111827)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: _GlassCard(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    coin.symbol,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Text(
                        "Harga Sekarang",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "\$${coin.priceUsd.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text(
                        "Perubahan 24 jam",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "${coin.change24h.toStringAsFixed(2)}%",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: coin.change24h >= 0
                              ? const Color(0xFF22C55E)
                              : const Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 12),
                  const Text(
                    "Holdings Kamu",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        "${coin.holdings.toStringAsFixed(6)} ${coin.symbol}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "\$${holdingsValue.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.swap_horiz),
                      label: const Text("Trade ${""}"),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          TradeScreen.routeName,
                          arguments: coin,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TradeScreen extends StatefulWidget {
  static const String routeName = "/trade";

  final CryptoCoin coin;

  const TradeScreen({super.key, required this.coin});

  @override
  State<TradeScreen> createState() => _TradeScreenState();
}

class _TradeScreenState extends State<TradeScreen> {
  final _amountController = TextEditingController();
  bool _isBuy = true;

  double get _amount {
    final text = _amountController.text.replaceAll(",", ".");
    return double.tryParse(text) ?? 0;
  }

  void _onConfirm() {
    final amount = _amount;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Jumlah harus lebih dari 0")),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF020617),
        title: const Text("Order Dibuat"),
        content: Text(
          "${_isBuy ? "BUY" : "SELL"} ${amount.toStringAsFixed(6)} ${widget.coin.symbol}\n"
          "Total: \$${(amount * widget.coin.priceUsd).toStringAsFixed(2)} (dummy)",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final coin = widget.coin;
    final totalUsd = _amount * coin.priceUsd;

    return Scaffold(
      appBar: AppBar(title: Text("Trade ${coin.symbol}")),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF020617), Color(0xFF111827)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: _GlassCard(
              width: double.infinity,
              child: Column(
                children: [
                  ToggleButtons(
                    isSelected: [_isBuy, !_isBuy],
                    onPressed: (index) {
                      setState(() {
                        _isBuy = index == 0;
                      });
                    },
                    borderRadius: BorderRadius.circular(12),
                    children: const [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        child: Text("BUY"),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 8,
                        ),
                        child: Text("SELL"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Text(
                        "Harga: \$${coin.priceUsd.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 14),
                      ),
                      const Spacer(),
                      Text(
                        "Holdings: ${coin.holdings.toStringAsFixed(6)} ${coin.symbol}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: "Jumlah ${coin.symbol}",
                      border: const OutlineInputBorder(),
                      suffixText: coin.symbol,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Total: \$${totalUsd.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _onConfirm,
                      child: Text(
                        _isBuy
                            ? "Konfirmasi BUY ${coin.symbol}"
                            : "Konfirmasi SELL ${coin.symbol}",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////
// WIDGET KECIL: GLASS CARD & PILL CHIP
//////////////////////////////////////////////////////

class _GlassCard extends StatelessWidget {
  final Widget child;
  final double? width;

  const _GlassCard({required this.child, this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF020617).withOpacity(0.85),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1F2937)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _PillChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _PillChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: const Color(0xFF4B5563)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
