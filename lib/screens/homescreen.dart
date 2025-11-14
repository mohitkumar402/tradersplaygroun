
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/stock_service.dart';
import '../models/stock_model.dart';
import '../widgets/stock_card_pro.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final StockService stockService = StockService();
  List<Stock> stocks = [];
  List<Stock> filteredStocks = [];
  List<String> watchlist = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadWatchlist();
  }

  void loadWatchlist() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      watchlist = prefs.getStringList("watchlist") ?? ["AAPL", "TSLA", "GOOGL", "MSFT", "AMZN", "NFLX", "NVDA", "META", "BABA", "BRK.A",
      "JPM", "V", "DIS", "PYPL", "ADBE", "INTC", "CSCO", "PEP", "KO", "PFE",
      "MRNA", "NKE", "AMD", "XOM", "CVX", "WMT", "T", "UNH", "BAC", "MA",
      "PG", "GS", "LLY", "TMO", "AVGO", "ABT", "CRM", "COST", "DHR", "NEE",
      "MCD", "HON", "TXN", "VZ", "UPS", "ACN", "CMCSA", "QCOM", "ORCL", "IBM",
      "BLK", "MDT", "LMT", "SBUX", "LIN", "ISRG", "CVS", "RTX", "NOW", "LOW",
      "AMAT", "BKNG", "TGT", "SPGI", "GE", "ADP", "INTU", "SCHW", "CAT", "MMM",
      "C", "FIS", "AXP", "GILD", "SYK", "USB", "ZTS", "DE", "DUK", "SO",
      "BDX", "TJX", "CL", "BSX", "PGR", "PNC", "CCI", "HUM", "TFC", "WM",
      "NSC", "CB", "CI", "EL", "SHW", "ITW", "LRCX", "D", "ECL", "APD",
      "HCA", "AON", "MET", "ICE", "FDX", "EW", "MCO", "PSA", "ADSK", "MAR",
      "CSX", "ROP", "DOW", "IDXX", "MSCI", "EMR", "EQIX", "NOC", "PEG", "FTNT",
      "CME", "MNST", "TRV", "F", "PPG", "MS", "VLO", "CLX", "OXY", "NEM",
      "DVN", "REGN", "KMB", "HLT", "EOG", "PH", "DLR", "MCHP", "TEL", "XEL",
      "ALL", "AIG", "PRU", "DXCM", "AZO", "AMP", "AFL", "SRE", "SBAC", "SNPS",
      "RSG", "EXC", "STZ", "BAX", "LHX", "RMD", "DTE", "TDG", "HES", "CMG",
      "WELL", "ZBH", "BXP", "CHD", "MTD", "EQR", "VICI", "IFF", "LEN", "EFX",
      "AVB", "CAG", "VRSN", "CTAS", "WY", "CDNS", "FANG", "PAYX", "OTIS", "LUV",
      "WMB", "AWK", "ETN", "HIG", "TXT", "PCAR", "OKE", "XYL", "AEE", "DOV",
      "PPL", "TYL", "CE", "PEG", "BF.B", "NDAQ", "NTAP", "WEC", "BALL", "HOLX",
      "TSCO", "JKHY", "FAST", "EXPD", "PTC", "BBY", "HSY", "CINF", "KEYS", "FE",
      "EVRG", "CMS", "ROK", "DRE", "PNR", "CMSA", "MLM", "ARE", "GWW", "VMC",
      "FTV", "STE", "IDXX", "IP", "ODFL", "WAB", "MTB", "LH", "BIO", "CTLT",
      "TROW", "UAL", "AES", "LNT", "ETR", "PPG", "ZBRA", "TRGP", "CBOE", "HWM",
      "WTW", "BKR", "RJF", "JNPR", "RHI", "PFG", "FRT", "WRB", "BWA", "SNA",
      "LYB", "CFG", "VTR", "PEAK", "NRG", "EXR", "PKI", "CHRW", "RCL", "ULTA",
      "FOXA", "FOX", "IPG", "MOH", "NVR", "LYV", "JBHT", "GPC", "AAL", "NI",
      "HST", "PNW", "ATO", "MKC", "ALK", "MAS", "SEE", "LEG", "AAP", "LDOS",
      "EIX", "ROL", "UHS", "WDC", "PNR", "HEI", "WHR", "REG", "SRCL", "MHK",
      "L", "BF.A", "EMN", "FMC", "TXT", "ETR", "HOG", "SJM", "HRL", "HAS",
      "CMA", "ZION", "NWL", "IVZ", "KIM", "PBCT", "UNM", "PWR", "RE", "AIV",
      "LKQ", "VNO", "PNC-P", "PNC-Q", "PNC-R", "PNC-S", "PNC-T", "PNC-U", "PNC-V", "PNC-W",
      "PNC-X", "PNC-Y", "PNC-Z", "PNC-AA", "PNC-BB", "PNC-CC", "PNC-DD", "PNC-EE", "PNC-FF", "PNC-GG"
    ];
      stockService.connect(watchlist, updateStockData);
    });
  }
  //  void loadMore() {
    // setState(() {
      // if (currentLimit + 20 <= watchlist.length) {
        // currentLimit += 20;
      // } else {
        // currentLimit = watchlist.length; // Load all remaining stocks
      // }
    // });
  // }


  void saveWatchlist() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList("watchlist", watchlist);
  }

  void updateStockData(Stock updatedStock) {
    setState(() {
      int index = stocks.indexWhere((s) => s.name == updatedStock.name);
      if (index != -1) {
        stocks[index] = updatedStock;
      } else {
        stocks.add(updatedStock);
      }
      filterStocks();
    });
  }

  void filterStocks() {
    String query = searchController.text.toUpperCase();
    setState(() {
      filteredStocks = stocks.where((stock) => stock.name.contains(query)).toList();
    });
  }

  void addStockToWatchlist(String symbol) {
    setState(() {
      if (!watchlist.contains(symbol)) {
        watchlist.add(symbol);
        saveWatchlist();
        stockService.connect([symbol], updateStockData);
      }
    });
  }

  void removeStockFromWatchlist(String symbol) {
    setState(() {
      watchlist.remove(symbol);
      saveWatchlist();
      stocks.removeWhere((stock) => stock.name == symbol);
      filterStocks();
    });
  }

  @override
  void dispose() {
    stockService.disconnect();
    searchController.dispose();
    super.dispose();
  }

  Widget _buildLoadingContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Loading indicator with message
          Center(
            child: Column(
              children: [
                const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00D4FF)),
                ),
                const SizedBox(height: 16),
                Text(
                  'Connecting to live market data...',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          
          // Market Insights Section
          _buildSectionHeader('📊 Market Insights', Icons.trending_up),
          const SizedBox(height: 16),
          _buildInfoCard(
            'Market Hours',
            'US Stock Market operates from 9:30 AM to 4:00 PM EST, Monday through Friday. Pre-market trading starts at 4:00 AM EST.',
            Icons.access_time,
            Colors.blue,
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            'Real-Time Data',
            'Stock prices update in real-time through WebSocket connections. Price changes are reflected instantly as trades occur.',
            Icons.speed,
            Colors.green,
          ),
          const SizedBox(height: 12),
          _buildInfoCard(
            'Market Volatility',
            'Stock prices can fluctuate rapidly. Always do your research and consider your risk tolerance before trading.',
            Icons.show_chart,
            Colors.orange,
          ),
          
          const SizedBox(height: 32),
          
          // Trading Tips Section
          _buildSectionHeader('💡 Trading Tips', Icons.lightbulb_outline),
          const SizedBox(height: 16),
          _buildTipCard(
            'Diversification',
            'Spread your investments across different sectors to reduce risk. Don\'t put all your eggs in one basket.',
          ),
          const SizedBox(height: 12),
          _buildTipCard(
            'Research First',
            'Always research companies before investing. Look at financial reports, news, and market trends.',
          ),
          const SizedBox(height: 12),
          _buildTipCard(
            'Risk Management',
            'Set stop-loss orders to limit potential losses. Never invest more than you can afford to lose.',
          ),
          const SizedBox(height: 12),
          _buildTipCard(
            'Long-Term Perspective',
            'Short-term trading can be risky. Consider long-term investments for more stable returns.',
          ),
          
          const SizedBox(height: 32),
          
          // Key Terms Section
          _buildSectionHeader('📚 Key Trading Terms', Icons.menu_book),
          const SizedBox(height: 16),
          _buildTermCard('Bull Market', 'A market characterized by rising prices and investor optimism.'),
          const SizedBox(height: 12),
          _buildTermCard('Bear Market', 'A market with falling prices and pessimistic investor sentiment.'),
          const SizedBox(height: 12),
          _buildTermCard('Volume', 'The number of shares traded in a given period. High volume indicates strong interest.'),
          const SizedBox(height: 12),
          _buildTermCard('Market Cap', 'Total value of a company\'s outstanding shares. Calculated as share price × shares outstanding.'),
          
          const SizedBox(height: 32),
          
          // Quick Stats Section
          _buildSectionHeader('📈 Quick Stats', Icons.analytics),
          const SizedBox(height: 16),
          _buildStatsGrid(),
          
          const SizedBox(height: 32),
          
          // Notes Section
          _buildSectionHeader('📝 Important Notes', Icons.note),
          const SizedBox(height: 16),
          _buildNoteCard(
            'Market Data Disclaimer',
            'Stock prices and data are for informational purposes only. Past performance does not guarantee future results. Always consult with a financial advisor before making investment decisions.',
            Colors.red.withOpacity(0.2),
          ),
          const SizedBox(height: 12),
          _buildNoteCard(
            'Real-Time Updates',
            'This platform provides real-time stock data through WebSocket connections. Data may have slight delays depending on your connection.',
            Colors.blue.withOpacity(0.2),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF00D4FF), size: 24),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(String title, String description, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard(String title, String tip) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF00D4FF).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF00D4FF).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Color(0xFF00D4FF), size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            tip,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.8),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermCard(String term, String definition) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            term,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00D4FF),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            definition,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.7),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard('S&P 500', '500', 'Largest US companies'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard('NASDAQ', '3000+', 'Tech-focused stocks'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard('NYSE', '2000+', 'Traditional companies'),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String number, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF00D4FF).withOpacity(0.2),
            const Color(0xFF0066FF).withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF00D4FF).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00D4FF),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteCard(String title, String note, Color backgroundColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.white70, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            note,
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withOpacity(0.8),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Live Stock Market")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search Stocks...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: (value) => filterStocks(),
            ),
          ),
          ElevatedButton(
            onPressed: () => setState(() {}),
            child: Text("🔄 Refresh Stocks"),
          ),
          Expanded(
            child: stocks.isEmpty
                ? _buildLoadingContent()
                : ListView.builder(
                    itemCount: filteredStocks.length,
                    itemBuilder: (context, index) {
                      return StockCardPro(
                        stock: filteredStocks[index],
                        onRemove: () => removeStockFromWatchlist(filteredStocks[index].name),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
