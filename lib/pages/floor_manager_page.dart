import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart'; // Using the new fl_chart package
import '../theme.dart';
import 'package:collection/collection.dart';

class FloorManagerPage extends StatefulWidget {
  const FloorManagerPage({super.key});

  @override
  State<FloorManagerPage> createState() => _FloorManagerPageState();
}

class _FloorManagerPageState extends State<FloorManagerPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: AppTheme.primaryBackground,
        appBar: AppBar(
          backgroundColor: const Color(0xFFEBEAF3),
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              // TODO: Implement navigation to a side menu if needed
            },
            color: const Color(0xFF2316A3),
          ),
          title: Text(
            'Overall dashboard',
            style: GoogleFonts.interTight(
              color: const Color(0xFF2316A3),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          elevation: 2,
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top Cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDashboardCard(
                        icon: Icons.inventory,
                        title: 'Quantity',
                        value: '500',
                      ),
                      _buildDashboardCard(
                        icon: Icons.calendar_month,
                        title: 'Due Date',
                        value: '20 Aug 2026',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Pie Chart Card
                  _buildPieChartCard(),
                  const SizedBox(height: 20),
                  // Bar Chart Cards
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildBarChartCard(
                        title: 'Workers',
                        data: [500, 700, 250, 600, 300, 150, 400],
                      ),
                      _buildBarChartCard(
                        title: 'Machines',
                        data: [250, 700, 400, 600, 300, 200, 500],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // A reusable widget for the smaller dashboard cards
  Widget _buildDashboardCard({required IconData icon, required String title, required String value}) {
    return Material(
      elevation: 12,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        height: 91,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 18, top: 10),
              child: Row(
                children: [
                  Icon(icon, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: AppTheme.bodyMedium(context).copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 18, top: 8),
              child: Text(
                value,
                style: GoogleFonts.interTight(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Pie Chart Card
  Widget _buildPieChartCard() {
    // The data for the pie chart
    final List<PieData> pieData = [
      PieData('Jobs Completed', 20, const Color(0xFF4B68FF)),
      PieData('Jobs in Progress', 10, Colors.cyan.shade200),
      PieData('Jobs Incomplete', 5, Colors.red.shade400),
    ];

    final total = pieData.map((e) => e.value).sum;
    final percentageCompleted = (pieData[0].value / total * 100).round();

    return Material(
      elevation: 12,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: AppTheme.secondaryBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sections: pieData.map((data) {
                        return PieChartSectionData(
                          color: data.color,
                          value: data.value.toDouble(),
                          title: '', // We use the center text to show percentage
                          radius: 60,
                        );
                      }).toList(),
                      borderData: FlBorderData(show: false),
                      sectionsSpace: 0,
                      centerSpaceRadius: 40,
                    ),
                  ),
                  Text(
                    '$percentageCompleted%',
                    style: GoogleFonts.interTight(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryText,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // Legend
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegendItem(const Color(0xFF4B68FF), 'Jobs Completed'),
                _buildLegendItem(Colors.cyan.shade200, 'Jobs in Progress'),
                _buildLegendItem(Colors.red.shade400, 'Jobs Incomplete'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Bar Chart Card
  Widget _buildBarChartCard({required String title, required List<int> data}) {
    final List<String> labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return Material(
      elevation: 12,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        height: 250,
        decoration: BoxDecoration(
          color: AppTheme.secondaryBackground,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: 750,
                    barGroups: data.mapIndexed((index, value) {
                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: value.toDouble(),
                            color: AppTheme.primaryColor,
                            width: 10,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ],
                      );
                    }).toList(),
                    titlesData: FlTitlesData(
                      show: true,
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 28,
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            return Text(labels[value.toInt()], style: const TextStyle(fontSize: 10));
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(
                      show: false,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          color: color,
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

class PieData {
  final String category;
  final int value;
  final Color color;
  PieData(this.category, this.value, this.color);
}
