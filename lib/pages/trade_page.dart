// lib/pages/trade_page.dart
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/stock_model.dart';

/// Full-featured trade screen for a single Stock.
/// Expects a `Stock` model with fields: name (String), price (double), change (double), trend (List<double>).
class TradePage extends StatefulWidget {
  final Stock stock;

  const TradePage({super.key, required this.stock});

  @override
  State<TradePage> createState() => _TradePageState();
}

class _TradePageState extends State<TradePage> with SingleTickerProviderStateMixin {
  bool isBuy = true;
  String orderType = 'Market'; // Market, Limit, Stop
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController(text: '1');
  bool _submitting = false;

  final List<_OrderRecord> _orders = [];

  late AnimationController _shakeController;

  @override
  void initState() {
    super.initState();
    _priceController.text = widget.stock.price.toStringAsFixed(2);
    _shakeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
  }

  @override
  void dispose() {
    _priceController.dispose();
    _quantityController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  double get _price {
    if (orderType == 'Market') {
      return widget.stock.price;
    } else {
      return double.tryParse(_priceController.text.replaceAll(',', '')) ?? 0.0;
    }
  }

  int get _quantity => int.tryParse(_quantityController.text) ?? 0;
  double get _total => (_price * _quantity).abs();

  String _formatCurrency(double value) {
    final f = NumberFormat.currency(locale: 'en_US', symbol: '\$');
    return f.format(value);
  }

  void _changeQuantity(int delta) {
    final current = _quantity;
    final next = (current + delta).clamp(0, 1000000);
    _quantityController.text = next.toString();
    setState(() {});
  }

  void _toggleBuySell() => setState(() => isBuy = !isBuy);

  Future<void> _submitOrder() async {
    final qty = _quantity;
    final pr = _price;
    if (qty <= 0) {
      _shakeAndWarn('Quantity must be greater than 0');
      return;
    }
    if (orderType != 'Market' && pr <= 0) {
      _shakeAndWarn('Please enter a valid price for $orderType orders.');
      return;
    }

    setState(() => _submitting = true);

    final order = _OrderRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      symbol: widget.stock.name,
      side: isBuy ? 'Buy' : 'Sell',
      type: orderType,
      price: orderType == 'Market' ? widget.stock.price : pr,
      quantity: qty,
      timestamp: DateTime.now(),
      status: OrderStatus.pending,
    );

    setState(() => _orders.insert(0, order));

    try {
      await Future.delayed(const Duration(seconds: 2));
      final rnd = Random().nextInt(100);
      if (rnd < 90) {
        _updateOrderStatus(order.id, OrderStatus.filled);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${order.side} ${order.quantity} ${order.symbol} executed at ${_formatCurrency(order.price)}'), backgroundColor: Colors.green));
      } else {
        _updateOrderStatus(order.id, OrderStatus.rejected);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text('Order rejected by exchange'), backgroundColor: Colors.redAccent));
      }
    } catch (e) {
      _updateOrderStatus(order.id, OrderStatus.rejected);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order failed: $e')));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _updateOrderStatus(String id, OrderStatus status) {
    final i = _orders.indexWhere((o) => o.id == id);
    if (i != -1) {
      setState(() {
        _orders[i] = _orders[i].copyWith(status: status);
      });
    }
  }

  void _shakeAndWarn(String message) {
    _shakeController.forward(from: 0);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.orange));
  }

  void _prefillPriceWithMarket() {
    _priceController.text = widget.stock.price.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final priceDelta = widget.stock.change;
    final priceColor = priceDelta >= 0 ? Colors.greenAccent : Colors.redAccent;

    return Scaffold(
      appBar: AppBar(
        title: Text('Trade ${widget.stock.name}'),
        actions: [
          IconButton(icon: const Icon(Icons.info_outline), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Stock details not implemented here'))))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            _buildHeader(priceColor),
            const SizedBox(height: 12),
            Row(children: [Expanded(child: _buildMiniChartCard()), const SizedBox(width: 12), Expanded(child: _buildPositionSummaryCard(priceColor))]),
            const SizedBox(height: 12),
            _buildOrderForm(),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitting ? null : _submitOrder,
                style: ElevatedButton.styleFrom(backgroundColor: isBuy ? Colors.green : Colors.redAccent, padding: const EdgeInsets.symmetric(vertical: 14)),
                child: _submitting ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : Text('${isBuy ? "Buy" : "Sell"} • ${_formatCurrency(_total)}'),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(child: _buildOrderHistory()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: _toggleBuySell, tooltip: 'Toggle Buy/Sell', backgroundColor: isBuy ? Colors.green : Colors.redAccent, child: Icon(isBuy ? Icons.arrow_upward : Icons.arrow_downward)),
    );
  }

  Widget _buildHeader(Color priceColor) {
    return Row(
      children: [
        CircleAvatar(child: Text(widget.stock.name[0])),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.stock.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text('Real-time price', style: TextStyle(color: Colors.grey[500]))])),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('\$${widget.stock.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: priceColor)), const SizedBox(height: 4), Text('${widget.stock.change.toStringAsFixed(2)}%', style: TextStyle(color: priceColor))]),
      ],
    );
  }

  Widget _buildMiniChartCard() {
    final trend = (widget.stock.trend.isNotEmpty) ? widget.stock.trend : [widget.stock.price - 2, widget.stock.price - 1, widget.stock.price, widget.stock.price + 1];
    return Container(padding: const EdgeInsets.all(10), decoration: _cardDecoration(), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Price sparkline', style: TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 8), SizedBox(height: 64, child: CustomPaint(painter: _SparklinePainter(trend, accentColor: Colors.indigoAccent), child: Container())), const SizedBox(height: 8), Text('Last: \$${trend.last.toStringAsFixed(2)}')]));
  }

  Widget _buildPositionSummaryCard(Color priceColor) {
    final positionsValue = _orders.where((o) => o.status == OrderStatus.filled && o.side == 'Buy').fold<double>(0.0, (prev, o) => prev + o.price * o.quantity);
    final pnl = positionsValue - 0;
    return Container(padding: const EdgeInsets.all(10), decoration: _cardDecoration(), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Position', style: TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 8), Text('Total value: ${_formatCurrency(positionsValue)}'), const SizedBox(height: 6), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Unrealized P/L', style: TextStyle(color: pnl >= 0 ? Colors.greenAccent : Colors.redAccent)), Text(_formatCurrency(pnl), style: TextStyle(fontWeight: FontWeight.bold, color: pnl >= 0 ? Colors.greenAccent : Colors.redAccent))]), const SizedBox(height: 8), OutlinedButton(onPressed: () {}, child: const Text('Close position'))]));
  }

  BoxDecoration _cardDecoration() => BoxDecoration(color: Theme.of(context).cardColor, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 6))]);

  Widget _buildOrderForm() {
    return Container(padding: const EdgeInsets.all(12), decoration: _cardDecoration(), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [ChoiceChip(label: const Text('Buy'), selected: isBuy, selectedColor: Colors.green, onSelected: (v) => setState(() => isBuy = v)), const SizedBox(width: 8), ChoiceChip(label: const Text('Sell'), selected: !isBuy, selectedColor: Colors.redAccent, onSelected: (v) => setState(() => isBuy = !v)), const Spacer(), DropdownButton<String>(value: orderType, items: const [DropdownMenuItem(value: 'Market', child: Text('Market')), DropdownMenuItem(value: 'Limit', child: Text('Limit')), DropdownMenuItem(value: 'Stop', child: Text('Stop'))], onChanged: (v) { setState(() { orderType = v ?? 'Market'; if (orderType == 'Market') _prefillPriceWithMarket(); }); })]),
      const SizedBox(height: 12),
      TextFormField(controller: _priceController, enabled: orderType != 'Market', keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: orderType == 'Market' ? 'Market price' : 'Price', prefixText: '\$', suffixIcon: orderType != 'Market' ? IconButton(icon: const Icon(Icons.refresh), onPressed: _prefillPriceWithMarket) : null), onChanged: (_) => setState(() {})),
      const SizedBox(height: 12),
      Row(children: [IconButton(onPressed: () => _changeQuantity(-1), icon: const Icon(Icons.remove_circle_outline)), SizedBox(width: 90, child: TextFormField(controller: _quantityController, keyboardType: TextInputType.number, textAlign: TextAlign.center, onChanged: (_) => setState(() {}), decoration: const InputDecoration(border: UnderlineInputBorder()))), IconButton(onPressed: () => _changeQuantity(1), icon: const Icon(Icons.add_circle_outline)), const SizedBox(width: 12), Expanded(child: Text('Total: ${_formatCurrency(_total)}', style: const TextStyle(fontWeight: FontWeight.bold)))]), const SizedBox(height: 8), Row(children: const [Chip(label: Text('GTC')), SizedBox(width: 8), Chip(label: Text('IOC')), SizedBox(width: 8), Chip(label: Text('FOK'))]),
    ]));
  }

  Widget _buildOrderHistory() {
    return Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor, borderRadius: BorderRadius.circular(8)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Order History', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), const SizedBox(height: 8), Expanded(child: _orders.isEmpty ? const Center(child: Text('No orders yet')) : ListView.separated(itemCount: _orders.length, separatorBuilder: (_, __) => const Divider(), itemBuilder: (context, index) { final o = _orders[index]; return ListTile(dense: true, contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4), leading: CircleAvatar(backgroundColor: o.side == 'Buy' ? Colors.greenAccent : Colors.redAccent, child: Text(o.side[0])), title: Text('${o.side} ${o.quantity} ${o.symbol} @ ${_formatCurrency(o.price)}'), subtitle: Text('${o.type} • ${DateFormat.Hms().format(o.timestamp)}'), trailing: _orderStatusChip(o.status), onTap: () { if (o.status == OrderStatus.pending) { showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Cancel order?'), content: const Text('Cancel pending order? (demo only)'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('No')), TextButton(onPressed: () { Navigator.pop(context); _updateOrderStatus(o.id, OrderStatus.cancelled); }, child: const Text('Yes'))])); } }, ); }, ), ), ]));
  }

  Widget _orderStatusChip(OrderStatus s) {
    switch (s) {
      case OrderStatus.pending:
        return const Chip(label: Text('PENDING'), backgroundColor: Colors.orangeAccent);
      case OrderStatus.filled:
        return const Chip(label: Text('FILLED'), backgroundColor: Colors.green);
      case OrderStatus.rejected:
        return const Chip(label: Text('REJECTED'), backgroundColor: Colors.redAccent);
      case OrderStatus.cancelled:
        return const Chip(label: Text('CANCELLED'), backgroundColor: Colors.grey);
    }
  }
}

enum OrderStatus { pending, filled, rejected, cancelled }

class _OrderRecord {
  final String id;
  final String symbol;
  final String side;
  final String type;
  final double price;
  final int quantity;
  final DateTime timestamp;
  final OrderStatus status;

  _OrderRecord({ required this.id, required this.symbol, required this.side, required this.type, required this.price, required this.quantity, required this.timestamp, required this.status });

  _OrderRecord copyWith({OrderStatus? status}) {
    return _OrderRecord(id: id, symbol: symbol, side: side, type: type, price: price, quantity: quantity, timestamp: timestamp, status: status ?? this.status);
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> points;
  final Color accentColor;
  _SparklinePainter(this.points, {this.accentColor = Colors.indigoAccent});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final paintLine = Paint()..color = accentColor..style = PaintingStyle.stroke..strokeWidth = 2.4..strokeCap = StrokeCap.round;
    final paintFill = Paint()..color = accentColor.withOpacity(0.12)..style = PaintingStyle.fill;

    final minVal = points.reduce(min);
    final maxVal = points.reduce(max);
    final diff = maxVal - minVal;
    final scaleY = diff == 0 ? 1.0 : (size.height / diff);
    final stepX = (points.length > 1) ? (size.width / (points.length - 1)) : size.width;

    final path = Path();
    for (int i = 0; i < points.length; i++) {
      final dx = i * stepX;
      final dy = size.height - ((points[i] - minVal) * scaleY);
      if (i == 0) path.moveTo(dx, dy); else path.lineTo(dx, dy);
    }

    final fill = Path.from(path);
    fill.lineTo(size.width, size.height);
    fill.lineTo(0, size.height);
    fill.close();

    canvas.drawPath(fill, paintFill);
    canvas.drawPath(path, paintLine);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
