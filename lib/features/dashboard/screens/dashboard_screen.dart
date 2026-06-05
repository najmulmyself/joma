import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/dashboard_controller.dart';

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: AppColors.textPrimary),
          onPressed: () {},
        ),
        title: const Text(
          AppStrings.appDisplayName,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined,
                    color: AppColors.textPrimary),
                onPressed: () {},
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {},
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.primaryLight,
                child: Text(
                  'মু',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.createSale),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return RefreshIndicator(
          onRefresh: () async => controller.loadDashboard(),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Greeting
              _GreetingSection(),
              const SizedBox(height: 16),
              // Summary cards 2x2
              _SummaryGrid(controller: controller),
              const SizedBox(height: 16),
              // Quick action buttons
              _QuickActionButtons(),
              const SizedBox(height: 20),
              // Low Stock
              if (controller.lowStockProducts.isNotEmpty) ...[
                _SectionHeader(
                  title: AppStrings.lowStock,
                  onViewAll: () => Get.toNamed(AppRoutes.inventory),
                ),
                const SizedBox(height: 10),
                ...controller.lowStockProducts.take(3).map(
                      (p) => _LowStockTile(product: p),
                    ),
                const SizedBox(height: 20),
              ],
              // Sales chart
              _SalesChartSection(),
              const SizedBox(height: 80),
            ],
          ),
        );
      }),
    );
  }
}

// ── Greeting ────────────────────────────────────────────────────────────────

class _GreetingSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          AppStrings.greeting,
          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
        SizedBox(height: 2),
        Text(
          'মুন স্টোর',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

// ── Summary Cards ────────────────────────────────────────────────────────────

class _SummaryGrid extends StatelessWidget {
  final DashboardController controller;
  const _SummaryGrid({required this.controller});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.55,
      children: [
        _StatCard(
          title: AppStrings.todaySales,
          value: CurrencyFormatter.format(controller.todaySales.value),
          icon: Icons.account_balance_wallet_rounded,
          bgColor: AppColors.primaryLight,
          iconBgColor: AppColors.primary.withValues(alpha: 0.15),
          valueColor: AppColors.primary,
          iconColor: AppColors.primary,
        ),
        _StatCard(
          title: AppStrings.todayProfit,
          value: CurrencyFormatter.format(controller.todayProfit.value),
          icon: Icons.trending_up_rounded,
          bgColor: const Color(0xFFE6F4EA),
          iconBgColor: const Color(0xFFC8E6C9),
          valueColor: const Color(0xFF1E8E3E),
          iconColor: const Color(0xFF1E8E3E),
        ),
        _StatCard(
          title: AppStrings.pendingDues,
          value: CurrencyFormatter.format(controller.pendingDues.value),
          icon: Icons.receipt_long_outlined,
          bgColor: const Color(0xFFFCE8E6),
          iconBgColor: const Color(0xFFFFCDD2),
          valueColor: AppColors.error,
          iconColor: AppColors.error,
        ),
        _StatCard(
          title: AppStrings.inventoryValue,
          value: CurrencyFormatter.format(controller.inventoryValue.value),
          icon: Icons.inventory_2_outlined,
          bgColor: const Color(0xFFEDE7F6),
          iconBgColor: const Color(0xFFD1C4E9),
          valueColor: const Color(0xFF6200EA),
          iconColor: const Color(0xFF6200EA),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color bgColor;
  final Color iconBgColor;
  final Color valueColor;
  final Color iconColor;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.bgColor,
    required this.iconBgColor,
    required this.valueColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: valueColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Quick Action Buttons ─────────────────────────────────────────────────────

class _QuickActionButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionButton(
            icon: Icons.shopping_cart_outlined,
            label: AppStrings.newSale,
            bgColor: const Color(0xFF00796B),
            fgColor: Colors.white,
            onTap: () => Get.toNamed(AppRoutes.createSale),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionButton(
            icon: Icons.apps_rounded,
            label: AppStrings.addStock,
            bgColor: AppColors.primaryLight,
            fgColor: AppColors.primary,
            onTap: () => Get.toNamed(AppRoutes.stockIn),
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color bgColor;
  final Color fgColor;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.bgColor,
    required this.fgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: fgColor, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: fgColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Section Header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const _SectionHeader({required this.title, required this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        GestureDetector(
          onTap: onViewAll,
          child: const Text(
            AppStrings.viewAll,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Low Stock Tile ───────────────────────────────────────────────────────────

class _LowStockTile extends StatelessWidget {
  final dynamic product;

  const _LowStockTile({required this.product});

  static const List<Color> _thumbColors = [
    Color(0xFFBCAAA4),
    Color(0xFFFFD54F),
    Color(0xFFA5D6A7),
    Color(0xFF90CAF9),
  ];

  @override
  Widget build(BuildContext context) {
    final colorIdx = product.name.hashCode.abs() % _thumbColors.length;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Color thumbnail
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _thumbColors[colorIdx],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'SKU: ${product.sku}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'স্টক: ${product.currentStock}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.error,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'স্বল্পতম: ${product.minStock}',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Sales Chart ──────────────────────────────────────────────────────────────

class _SalesChartSection extends StatelessWidget {
  static const List<String> _days = [
    'শনি', 'রবি', 'সোম', 'মঙ্গল', 'বুধ', 'বৃহ', 'শুক্র'
  ];
  static const List<double> _values = [
    4200, 6800, 5100, 9200, 12500, 7800, 3400
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                AppStrings.salesChart,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: CustomPaint(
              painter: _BarChartPainter(
                values: _values,
                labels: _days,
                barColor: AppColors.primary,
                highlightIndex: 4, // Wednesday (বুধ) — peak day
              ),
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarChartPainter extends CustomPainter {
  final List<double> values;
  final List<String> labels;
  final Color barColor;
  final int highlightIndex;

  const _BarChartPainter({
    required this.values,
    required this.labels,
    required this.barColor,
    required this.highlightIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final maxVal = values.reduce((a, b) => a > b ? a : b);
    final barWidth = (size.width / values.length) * 0.55;
    final spacing = size.width / values.length;
    const labelHeight = 20.0;
    final chartHeight = size.height - labelHeight;

    for (int i = 0; i < values.length; i++) {
      final barH = (values[i] / maxVal) * (chartHeight - 8);
      final x = spacing * i + (spacing - barWidth) / 2;
      final y = chartHeight - barH;

      final isHighlighted = i == highlightIndex;
      final paint = Paint()
        ..color = isHighlighted
            ? barColor
            : barColor.withValues(alpha: 0.35)
        ..style = PaintingStyle.fill;

      final rrect = RRect.fromRectAndCorners(
        Rect.fromLTWH(x, y, barWidth, barH),
        topLeft: const Radius.circular(4),
        topRight: const Radius.circular(4),
      );
      canvas.drawRRect(rrect, paint);

      // Label
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            fontSize: 10,
            color: isHighlighted ? barColor : AppColors.textSecondary,
            fontWeight:
                isHighlighted ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(x + (barWidth - tp.width) / 2, chartHeight + 4),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DashboardScreen extends GetView<DashboardController> {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dashboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return RefreshIndicator(
          onRefresh: () async => controller.loadDashboard(),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Summary Cards
              _SummaryGrid(controller: controller),
              const SizedBox(height: 24),

              // Low Stock Section
              if (controller.lowStockProducts.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppStrings.lowStock,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            )),
                    TextButton(
                      onPressed: () => Get.toNamed(AppRoutes.inventory),
                      child: const Text('সব দেখুন'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...controller.lowStockProducts.map(
                  (p) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.dueTile,
                        child: Icon(Icons.warning_amber_outlined, color: AppColors.error, size: 20),
                      ),
                      title: Text(p.name),
                      subtitle: Text('${p.categoryName} • SKU: ${p.sku}'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${p.currentStock}',
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.error)),
                          Text('মিনিমাম: ${p.minStock}',
                              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],

              // Quick Actions
              const SizedBox(height: 24),
              Text('দ্রুত অ্যাকশন',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              _QuickActions(),
            ],
          ),
        );
      }),
    );
  }
}

class _SummaryGrid extends StatelessWidget {
  final DashboardController controller;
  const _SummaryGrid({required this.controller});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _StatCard(
          title: AppStrings.todaySales,
          value: CurrencyFormatter.format(controller.todaySales.value),
          icon: Icons.trending_up,
          bgColor: AppColors.saleTile,
          iconColor: AppColors.primary,
        ),
        _StatCard(
          title: AppStrings.todayProfit,
          value: CurrencyFormatter.format(controller.todayProfit.value),
          icon: Icons.attach_money,
          bgColor: AppColors.profitTile,
          iconColor: AppColors.success,
        ),
        _StatCard(
          title: AppStrings.pendingDues,
          value: CurrencyFormatter.format(controller.pendingDues.value),
          icon: Icons.account_balance_wallet_outlined,
          bgColor: AppColors.dueTile,
          iconColor: AppColors.error,
        ),
        _StatCard(
          title: AppStrings.inventoryValue,
          value: CurrencyFormatter.format(controller.inventoryValue.value),
          icon: Icons.inventory_2_outlined,
          bgColor: AppColors.inventoryTile,
          iconColor: AppColors.warning,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: iconColor, size: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w800, color: iconColor)),
              Text(title,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      _Action(icon: Icons.add_shopping_cart, label: 'নতুন বিক্রয়', route: AppRoutes.createSale),
      _Action(icon: Icons.add_circle_outline, label: 'নতুন পণ্য', route: AppRoutes.addProduct),
      _Action(icon: Icons.person_add_outlined, label: 'গ্রাহক যোগ', route: AppRoutes.addCustomer),
      _Action(icon: Icons.bar_chart, label: 'রিপোর্ট', route: AppRoutes.reportsMenu),
    ];

    return Row(
      children: actions
          .map((a) => Expanded(
                child: GestureDetector(
                  onTap: () => Get.toNamed(a.route),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primaryLight,
                        child: Icon(a.icon, color: AppColors.primary),
                      ),
                      const SizedBox(height: 6),
                      Text(a.label,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }
}

class _Action {
  final IconData icon;
  final String label;
  final String route;
  const _Action({required this.icon, required this.label, required this.route});
}
