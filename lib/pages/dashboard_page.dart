import 'package:flutter/material.dart';
import '../services/stock_service.dart';
import '../models/stock_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  DashboardPageState createState() => DashboardPageState();
}

class DashboardPageState extends State<DashboardPage>
    with SingleTickerProviderStateMixin {
  final StockService stockService = StockService();
  List<Stock> stocks = [];
  bool isLoading = true;
  int currentLimit = 20;
  final List<String> stockSymbols = [
    "AAPL", "TSLA", "GOOGL", "MSFT", "AMZN", "NFLX", "NVDA", "META",
    "BABA", "BRK.A", "JPM", "V", "DIS", "PYPL", "ADBE", "INTC", "CSCO",
  ];

  @override
  void initState() {
    super.initState();
    fetchMarketData();
  }

  Future<void> fetchMarketData() async {
    setState(() => isLoading = true);
    final limit = currentLimit.clamp(0, stockSymbols.length);
    final symbolsToFetch = stockSymbols.sublist(0, limit);
    final fetchedStocks = await Future.wait(
      symbolsToFetch.map((s) => stockService.fetchStock(s)),
    );
    setState(() {
      stocks = fetchedStocks.whereType<Stock>().toList();
      isLoading = false;
    });
  }

  void loadMore() {
    setState(() {
      currentLimit =
          (currentLimit + 10).clamp(0, stockSymbols.length);
    });
    fetchMarketData();
  }

  void _navigateToProfile() {
    Navigator.pushNamed(context, '/home'); // profile route
  }

  void _navigateToTrade(Stock stock) {
    Navigator.pushNamed(context, '/trade', arguments: stock);
  }

  void _navigateToDetails(Stock stock) {
    Navigator.pushNamed(context, '/stock_details', arguments: stock);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0E1A),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _portfolioCard(),
                            const SizedBox(height: 16),
                            _chartSection(),
                            const SizedBox(height: 24),
                            _stockList(),
                            const SizedBox(height: 16),
                            _insightSection(),
                          ],
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =====================
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B1B2F), Color(0xFF0F0F1A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent,
            blurRadius: 12,
            spreadRadius: -4,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.currency_bitcoin, color: Colors.amber, size: 30),
          const SizedBox(width: 10),
          const Text(
            "Traders Playground",
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.white, fontSize: 20),
          ),
          const Spacer(),
          SizedBox(
            width: 200,
            height: 35,
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search...",
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.black38,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  // ================= PORTFOLIO ==================
  Widget _portfolioCard() {
    return NeonCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            const Icon(Icons.account_balance_wallet,
                size: 40, color: Colors.greenAccent),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Available Balance",
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                Text("USDT: \$5,000.00",
                    style: TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ]),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10))),
            onPressed: _navigateToProfile,
            child: const Text("View Profile"),
          ),
        ],
      ),
    );
  }

  // ================= CHART & ANALYTICS ===============
  Widget _chartSection() {
    return Row(
      children: [
        Expanded(
          child: NeonCard(
            child: SizedBox(
              height: 180,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.show_chart,
                        size: 40, color: Colors.cyanAccent),
                    SizedBox(height: 8),
                    Text("Portfolio Chart",
                        style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600)),
                    SizedBox(height: 4),
                    Text("Coming Soon...",
                        style: TextStyle(color: Colors.white54, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: NeonCard(
            child: SizedBox(
              height: 180,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.analytics_outlined,
                      size: 40, color: Colors.pinkAccent),
                  SizedBox(height: 8),
                  Text("Advanced Analytics",
                      style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text("AI Insights, Heatmaps & Alerts",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white54, fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ================= STOCK LIST =====================
  Widget _stockList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text("Market Overview",
              style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stocks.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final stock = stocks[index];
            return NeonCard(
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                leading: Icon(
                  stock.change > 0 ? Icons.trending_up : Icons.trending_down,
                  color: stock.change > 0 ? Colors.green : Colors.redAccent,
                  size: 30,
                ),
                title: Text(stock.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
                subtitle: Text(
                  "Price: \$${stock.price.toStringAsFixed(2)}  (${stock.change.toStringAsFixed(2)}%)",
                  style: TextStyle(
                      color: stock.change > 0
                          ? Colors.greenAccent
                          : Colors.redAccent,
                      fontSize: 13),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent),
                      onPressed: () => _navigateToTrade(stock),
                      child: const Text("Trade"),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side:
                            const BorderSide(color: Colors.white54, width: 1.2),
                      ),
                      onPressed: () => _navigateToDetails(stock),
                      child: const Text("View",
                          style: TextStyle(color: Colors.white70)),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        if (currentLimit < stockSymbols.length)
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent),
              onPressed: loadMore,
              child: const Text("Load More"),
            ),
          ),
      ],
    );
  }

  // ================= INSIGHT SECTION =================
  Widget _insightSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text("Market Insights",
              style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: NeonCard(
                child: Column(
                  children: const [
                    Icon(Icons.star, color: Colors.amber, size: 30),
                    SizedBox(height: 8),
                    Text("Top Gainers",
                        style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600)),
                    Text("TSLA, NVDA, AAPL",
                        style: TextStyle(color: Colors.white54)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: NeonCard(
                child: Column(
                  children: const [
                    Icon(Icons.trending_down,
                        color: Colors.redAccent, size: 30),
                    SizedBox(height: 8),
                    Text("Top Losers",
                        style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600)),
                    Text("META, AMD, PYPL",
                        style: TextStyle(color: Colors.white54)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ============ Neon Card Widget (Reusable) ==============
class NeonCard extends StatefulWidget {
  final Widget child;
  const NeonCard({super.key, required this.child});

  @override
  State<NeonCard> createState() => _NeonCardState();
}

class _NeonCardState extends State<NeonCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _hover
                ? [const Color(0xFF202045), const Color(0xFF0A0A18)]
                : [const Color(0xFF171728), const Color(0xFF0C0C15)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: _hover
              ? [
                  BoxShadow(
                      color: Colors.blueAccent.withOpacity(0.7),
                      blurRadius: 20,
                      spreadRadius: 1),
                ]
              : [
                  BoxShadow(
                      color: Colors.black54,
                      blurRadius: 10,
                      spreadRadius: 0),
                ],
          border: Border.all(
              color: _hover
                  ? Colors.blueAccent.withOpacity(0.7)
                  : Colors.white10,
              width: 1.2),
        ),
        child: widget.child,
      ),
    );
  }
}
