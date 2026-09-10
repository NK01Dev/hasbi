import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hasbi/core/theme/text_styles.dart';
import 'package:hasbi/features/finance/providers/stats_provider.dart';
import 'package:hasbi/features/finance/data/models/finance_enums.dart';

class StatsTrendChart extends StatelessWidget {
  final List<DailySpending> expenseTrend;
  final List<DailySpending> incomeTrend;
  final StatsPeriod period;

  const StatsTrendChart({
    super.key,
    required this.expenseTrend,
    required this.incomeTrend,
    required this.period,
  });

  @override
  Widget build(BuildContext context) {
    // Merge trends to find max Y
    final allAmounts = [
      ...expenseTrend.map((e) => e.amount),
      ...incomeTrend.map((e) => e.amount),
    ];
    final maxY =
        (allAmounts.isEmpty
            ? 100.0
            : allAmounts.reduce((a, b) => a > b ? a : b)) *
        1.2;

    // Calculate averages
    final expenseAvg = expenseTrend.isEmpty
        ? 0.0
        : expenseTrend.map((e) => e.amount).reduce((a, b) => a + b) /
              expenseTrend.length;
    final incomeAvg = incomeTrend.isEmpty
        ? 0.0
        : incomeTrend.map((e) => e.amount).reduce((a, b) => a + b) /
              incomeTrend.length;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              StatsTrendHeaderItem(
                title: 'Expense\nTrend',
                avg: expenseAvg,
                color: const Color(0xFF1E556B),
              ), // Dark Blue
              SizedBox(width: 24.w),
              StatsTrendHeaderItem(
                title: 'Income\nTrend',
                avg: incomeAvg,
                color: const Color(0xFF4CAF50),
              ), // Green
            ],
          ),
          SizedBox(height: 24.h),
          AspectRatio(
            aspectRatio: 1.5,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxY,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => Colors.blueGrey,
                    tooltipPadding: EdgeInsets.all(8.w),
                    tooltipMargin: 8,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        rod.toY.toStringAsFixed(0),
                        TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30.h,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= expenseTrend.length) {
                          return const SizedBox();
                        }
                        // Use expense trend date for labels (assuming same buckets)
                        return Padding(
                          padding: EdgeInsets.only(top: 8.h),
                          child: Text(
                            _getBottomLabel(
                              expenseTrend[index].date,
                              period,
                              index,
                            ),
                            style: TextStyleHelper.textStyle10(
                              color: Colors.grey.shade400,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                barGroups: List.generate(expenseTrend.length, (index) {
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      // Expense Bar
                      BarChartRodData(
                        toY: expenseTrend[index].amount,
                        color: const Color(0xFF1E556B),
                        width: 8.w,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      // Income Bar
                      BarChartRodData(
                        toY: incomeTrend.length > index
                            ? incomeTrend[index].amount
                            : 0,
                        color: const Color(0xFF4CAF50),
                        width: 8.w,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                    ],
                    barsSpace: 4.w,
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getBottomLabel(DateTime date, StatsPeriod period, int index) {
    // Simplified label logic
    switch (period) {
      case StatsPeriod.day:
        return '${date.hour}';
      case StatsPeriod.week:
        // return DateFormat('E').format(date).substring(0, 1);
        // Standardize: "MON", "FRI", "SUN" shown in image
        const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
        return days[date.weekday - 1];
      case StatsPeriod.month:
        return '${date.day}';
      case StatsPeriod.year:
        return '${date.month}';
    }
  }
}

class StatsTrendHeaderItem extends StatelessWidget {
  final String title;
  final double avg;
  final Color color;

  const StatsTrendHeaderItem({
    super.key,
    required this.title,
    required this.avg,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyleHelper.textStyle14(
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Daily Avg:\n\$${avg.toStringAsFixed(0)}',
          style: TextStyleHelper.textStyle11(color: Colors.grey.shade500),
        ),
      ],
    );
  }
}
