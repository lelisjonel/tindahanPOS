import 'package:flutter/material.dart';

void main() {
  runApp(const TindaJuanApp());
}

class AppColors {
  static const tindaGreen = Color(0xFF22B14C);
  static const sariYellow = Color(0xFFFFC72C);
  static const juanRed = Color(0xFFE53935);
  static const kahaCharcoal = Color(0xFF2B2B2B);
  static const papelWhite = Color(0xFFFEF9F0);
  static const muted = Color(0xFF74746B);
  static const line = Color(0xFFECE2CF);
  static const walletBlue = Color(0xFF1570EF);
}

class TindaJuanApp extends StatelessWidget {
  const TindaJuanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TindaJuan',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.papelWhite,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.tindaGreen,
          primary: AppColors.tindaGreen,
          secondary: AppColors.sariYellow,
          surface: Colors.white,
        ),
        fontFamily: 'Arial',
      ),
      home: const MainShell(),
    );
  }
}

enum AppTab {
  home('Home', 'Kahit offline', Icons.home_rounded),
  benta('Benta', 'Fast checkout', Icons.point_of_sale_rounded),
  paninda('Paninda', 'Stocks at presyo', Icons.inventory_2_rounded),
  utang('Utang', 'Lista ng suki', Icons.receipt_long_rounded),
  kaha('Kaha', 'Cash at wallet', Icons.account_balance_wallet_rounded),
  ulat('Ulat', 'Klaro ang today', Icons.assessment_rounded);

  const AppTab(this.title, this.subtitle, this.icon);

  final String title;
  final String subtitle;
  final IconData icon;
}

class DashboardMetric {
  const DashboardMetric(this.label, this.value, this.note, {this.warning = false});

  final String label;
  final String value;
  final String note;
  final bool warning;
}

class ActivityItem {
  const ActivityItem(this.letter, this.title, this.note, this.amount, this.color);

  final String letter;
  final String title;
  final String note;
  final String amount;
  final Color color;
}

class ProductItem {
  const ProductItem(this.name, this.unit, this.price, this.stock, {this.low = false});

  final String name;
  final String unit;
  final String price;
  final String stock;
  final bool low;
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  AppTab _selectedTab = AppTab.home;

  final metrics = const [
    DashboardMetric('Kaha', 'PHP 4,850', 'Expected cash drawer'),
    DashboardMetric('Utang', 'PHP 1,275', '4 suki may balance'),
    DashboardMetric('GCash', 'PHP 6,300', 'Ready for cash-in'),
    DashboardMetric('Low stocks', '3 items', 'Need restock soon', warning: true),
  ];

  final activities = const [
    ActivityItem('B', 'Cash sale', 'Lucky Me, Coke Mismo, shampoo sachet', 'PHP 186', AppColors.tindaGreen),
    ActivityItem('U', 'Utang added', 'Aling Nena', 'PHP 74', AppColors.juanRed),
    ActivityItem('G', 'GCash cash-out', 'Fee earned PHP 15', 'PHP 500', AppColors.walletBlue),
  ];

  final products = const [
    ProductItem('Lucky Me Beef', 'pack', 'PHP 16', '42 left'),
    ProductItem('Coke Mismo', 'bottle', 'PHP 22', '18 left'),
    ProductItem('Marlboro Stick', 'stick', 'PHP 10', '9 left', low: true),
    ProductItem('Shampoo Sachet', 'sachet', 'PHP 8', '7 left', low: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _AppHeader(tab: _selectedTab),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 18),
                child: _buildTabContent(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: AppTab.values.indexOf(_selectedTab),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE7F7EB),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) {
          setState(() => _selectedTab = AppTab.values[index]);
        },
        destinations: [
          for (final tab in AppTab.values)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(tab.icon, color: AppColors.tindaGreen),
              label: tab.title,
            ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return switch (_selectedTab) {
      AppTab.home => _HomeView(metrics: metrics, activities: activities, onOpenTab: _openTab),
      AppTab.benta => _BentaView(products: products),
      AppTab.paninda => _PanindaView(products: products),
      AppTab.utang => const _PlaceholderView(
          icon: Icons.receipt_long_rounded,
          title: 'Utang / Suki',
          body: 'Next Flutter phase: customer list, bayad utang, and ledger history.',
        ),
      AppTab.kaha => const _PlaceholderView(
          icon: Icons.account_balance_wallet_rounded,
          title: 'Kaha + GCash/Maya',
          body: 'Next Flutter phase: cash-in, cash-out, wallet movements, and fees.',
        ),
      AppTab.ulat => const _PlaceholderView(
          icon: Icons.assessment_rounded,
          title: 'Arawang Ulat',
          body: 'Reports will summarize benta, tubo, utang, stocks, and wallet movement.',
        ),
    };
  }

  void _openTab(AppTab tab) {
    setState(() => _selectedTab = tab);
  }
}

class _AppHeader extends StatelessWidget {
  const _AppHeader({required this.tab});

  final AppTab tab;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tab.subtitle.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tab == AppTab.home ? 'TindaJuan' : tab.title,
                  style: const TextStyle(
                    color: AppColors.kahaCharcoal,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFFE7F7EB),
              borderRadius: BorderRadius.circular(99),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(radius: 4, backgroundColor: AppColors.tindaGreen),
                SizedBox(width: 7),
                Text(
                  'Saved sa device',
                  style: TextStyle(
                    color: Color(0xFF166D32),
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView({
    required this.metrics,
    required this.activities,
    required this.onOpenTab,
  });

  final List<DashboardMetric> metrics;
  final List<ActivityItem> activities;
  final ValueChanged<AppTab> onOpenTab;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SummaryCard(),
        const SizedBox(height: 14),
        _QuickActions(onOpenTab: onOpenTab),
        const SizedBox(height: 14),
        _MetricGrid(metrics: metrics),
        const SizedBox(height: 18),
        _SectionCard(
          title: 'Recent',
          action: TextButton(
            onPressed: () => onOpenTab(AppTab.ulat),
            child: const Text('View all'),
          ),
          child: Column(
            children: [
              for (final activity in activities) _ActivityTile(activity: activity),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.kahaCharcoal,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        children: [
          Expanded(child: _SummaryValue(label: 'Benta today', value: 'PHP 3,420')),
          SizedBox(width: 12),
          Expanded(child: _SummaryValue(label: 'Tubo estimate', value: 'PHP 612')),
        ],
      ),
    );
  }
}

class _SummaryValue extends StatelessWidget {
  const _SummaryValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFF7DF9A),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.onOpenTab});

  final ValueChanged<AppTab> onOpenTab;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.9,
      children: [
        _ActionTile(
          title: 'Benta',
          subtitle: 'New sale',
          icon: Icons.point_of_sale_rounded,
          primary: true,
          onTap: () => onOpenTab(AppTab.benta),
        ),
        _ActionTile(
          title: 'Utang',
          subtitle: 'Lista suki',
          icon: Icons.receipt_long_rounded,
          onTap: () => onOpenTab(AppTab.utang),
        ),
        _ActionTile(
          title: 'Cash In',
          subtitle: 'GCash/Maya',
          icon: Icons.call_received_rounded,
          onTap: () => onOpenTab(AppTab.kaha),
        ),
        _ActionTile(
          title: 'Cash Out',
          subtitle: 'GCash/Maya',
          icon: Icons.call_made_rounded,
          onTap: () => onOpenTab(AppTab.kaha),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.primary = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final foreground = primary ? Colors.white : AppColors.kahaCharcoal;
    return Material(
      color: primary ? AppColors.tindaGreen : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: primary ? AppColors.tindaGreen : AppColors.line),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(icon, color: foreground),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: foreground,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: primary ? Colors.white : AppColors.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetricGrid extends StatelessWidget {
  const _MetricGrid({required this.metrics});

  final List<DashboardMetric> metrics;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.45,
      children: [
        for (final metric in metrics) _MetricCard(metric: metric),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({required this.metric});

  final DashboardMetric metric;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: metric.warning ? const Color(0xFFFFF2F1) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: metric.warning ? const Color(0xFFFFD1CE) : AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            metric.label,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Spacer(),
          Text(
            metric.value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.kahaCharcoal,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            metric.note,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _BentaView extends StatelessWidget {
  const _BentaView({required this.products});

  final List<ProductItem> products;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.kahaCharcoal,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Current cart',
                style: TextStyle(color: Color(0xFFF7DF9A), fontWeight: FontWeight.w800),
              ),
              Text(
                'PHP 0',
                style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.65,
          children: [
            for (final product in products)
              _ProductTile(product: product),
          ],
        ),
        const SizedBox(height: 16),
        const _SectionCard(
          title: 'Cart',
          child: _EmptyState(message: 'Flutter Phase 2 will wire cart state and checkout.'),
        ),
      ],
    );
  }
}

class _PanindaView extends StatelessWidget {
  const _PanindaView({required this.products});

  final List<ProductItem> products;

  @override
  Widget build(BuildContext context) {
    return _SectionCard(
      title: 'Paninda',
      action: TextButton(onPressed: () {}, child: const Text('Dagdag')),
      child: Column(
        children: [
          for (final product in products)
            _ProductListTile(product: product),
        ],
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product});

  final ProductItem product;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            '${product.price} / ${product.unit}',
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductListTile extends StatelessWidget {
  const _ProductListTile({required this.product});

  final ProductItem product;

  @override
  Widget build(BuildContext context) {
    return _InfoTile(
      leading: product.name.characters.first,
      leadingColor: product.low ? AppColors.juanRed : AppColors.tindaGreen,
      title: product.name,
      subtitle: '${product.stock} | ${product.price} / ${product.unit}',
      trailing: product.low ? 'Low' : 'OK',
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, this.action});

  final String title;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                ),
              ),
              if (action != null) action!,
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({required this.activity});

  final ActivityItem activity;

  @override
  Widget build(BuildContext context) {
    return _InfoTile(
      leading: activity.letter,
      leadingColor: activity.color,
      title: activity.title,
      subtitle: activity.note,
      trailing: activity.amount,
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.leading,
    required this.leadingColor,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final String leading;
  final Color leadingColor;
  final String title;
  final String subtitle;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: leadingColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              leading,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            trailing,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderView extends StatelessWidget {
  const _PlaceholderView({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        children: [
          Icon(icon, size: 54, color: AppColors.tindaGreen),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.muted, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.muted, fontWeight: FontWeight.w800),
      ),
    );
  }
}
