import 'package:expense_tracker_app/bar_graph/individual_bar.dart';

class BarData {
  final double monAmount;
  final double tueAmount;
  final double wedAmount;
  final double thurAmount;
  final double friAmount;
  final double satAmount;
  final double sunAmount;

  BarData({
    required this.sunAmount,
    required this.monAmount,
    required this.tueAmount,
    required this.wedAmount,
    required this.thurAmount,
    required this.friAmount,
    required this.satAmount,
  });

  List<IndividualBar> barData = [];

  //initialize  bar data

  void initializeBarData() {
    barData = [
      //sun
      IndividualBar(x: 0, y: sunAmount),

      //mon
      IndividualBar(x: 1, y: monAmount),

      //tuesday
      IndividualBar(x: 2, y: tueAmount),

      //wed
      IndividualBar(x: 3, y: wedAmount),

      //thursday
      IndividualBar(x: 4, y: thurAmount),

      //friday
      IndividualBar(x: 5, y: friAmount),

      //sat
      IndividualBar(x: 6, y: satAmount),
    ];
  }
}
