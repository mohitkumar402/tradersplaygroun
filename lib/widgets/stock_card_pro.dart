import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/stock_model.dart';

class StockCardPro extends StatefulWidget {
  final Stock stock;
  final VoidCallback? onTrade;
  final VoidCallback? onView;
  final VoidCallback? onRemove;
  final String? sector;

  const StockCardPro({
    super.key,
    required this.stock,
    this.onTrade,
    this.onView,
    this.onRemove,
    this.sector,
  });

  @override
  State<StockCardPro> createState() => _StockCardProState();
}

class _StockCardProState extends State<StockCardPro>
    with SingleTickerProviderStateMixin {
  bool _hover = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stock = widget.stock;
    final isRising =
        stock.trend.isNotEmpty && stock.trend.last > stock.trend.first;
    final changeColor = isRising ? Colors.greenAccent : Colors.redAccent;
    final sectorColor = _sectorColor(widget.sector ?? "General");

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hover ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              colors: _hover
                  ? [const Color(0xFF202044), const Color(0xFF12122A)]
                  : [const Color(0xFF181828), const Color(0xFF0C0C18)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
                color: changeColor.withOpacity(_hover ? 0.9 : 0.3), width: 1.4),
            boxShadow: [
              BoxShadow(
                color: changeColor.withOpacity(_hover ? 0.6 : 0.25),
                blurRadius: _hover ? 25 : 12,
                spreadRadius: _hover ? 1.5 : 0.5,
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(stock, changeColor, sectorColor),
              const SizedBox(height: 12),
              _buildTrendChart(stock, changeColor),
              const SizedBox(height: 10),
              _buildFooter(changeColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Stock stock, Color changeColor, Color sectorColor) {
    final isRising =
        stock.trend.isNotEmpty && stock.trend.last > stock.trend.first;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(children: [
          Stack(alignment: Alignment.center, children: [
            ScaleTransition(
              scale: Tween(begin: 0.9, end: 1.1)
                  .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut)),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [changeColor.withOpacity(0.6), Colors.transparent],
                    radius: 0.8,
                  ),
                ),
              ),
            ),
            Icon(
              isRising ? Icons.trending_up : Icons.trending_down,
              color: changeColor,
              size: 26,
            ),
          ]),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(stock.name,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    "\$${stock.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                        fontSize: 14),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isRising ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    color: changeColor,
                    size: 22,
                  ),
                  Text(
                    "${stock.change.toStringAsFixed(2)}%",
                    style: TextStyle(
                        color: changeColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13),
                  ),
                ],
              ),
            ],
          ),
        ]),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: sectorColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(widget.sector ?? "General",
              style: TextStyle(color: sectorColor, fontWeight: FontWeight.bold)),
        )
      ],
    );
  }

  Widget _buildTrendChart(Stock stock, Color color) {
    if (stock.trend.isEmpty) return const SizedBox(height: 50);
    final spots = List.generate(
        stock.trend.length, (i) => FlSpot(i.toDouble(), stock.trend[i]));
    final minY = stock.trend.reduce(min);
    final maxY = stock.trend.reduce(max);

    return SizedBox(
      height: 60,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          minY: minY * 0.995,
          maxY: maxY * 1.005,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: color,
              barWidth: 2.2,
              isStrokeCapRound: true,
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                    colors: [color.withOpacity(0.3), Colors.transparent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter),
              ),
              dotData: const FlDotData(show: false),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(Color color) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: _hover ? 1 : 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _footerButton(Icons.show_chart, "Trade", widget.onTrade, color),
          _footerButton(Icons.visibility, "View", widget.onView, Colors.cyan),
          _footerButton(Icons.delete_forever, "Remove", widget.onRemove, Colors.redAccent),
        ],
      ),
    );
  }

  Widget _footerButton(
      IconData icon, String label, VoidCallback? action, Color color) {
    return GestureDetector(
      onTap: action,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: color.withOpacity(0.15),
          border: Border.all(color: color.withOpacity(0.6), width: 1.0),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    color: color,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Color _sectorColor(String sector) {
    switch (sector.toLowerCase()) {
      case "tech":
        return Colors.cyanAccent;
      case "finance":
        return Colors.orangeAccent;
      case "energy":
        return Colors.yellowAccent;
      case "health":
        return Colors.pinkAccent;
      default:
        return Colors.blueAccent;
    }
  }
}
