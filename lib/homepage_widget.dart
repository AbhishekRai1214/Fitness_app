import 'package:fitness_app/exercide_widget.dart';
import 'package:flutter/material.dart';
import 'package:expandable/expandable.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';

class HomePageWidget extends StatefulWidget {
  const HomePageWidget({super.key});

  @override
  State<HomePageWidget> createState() => _HomePageWidgetState();
}


class _HomePageWidgetState extends State<HomePageWidget> {
  final ExpandableController _expandableController1 =
      ExpandableController(initialExpanded: false);
  final ExpandableController _expandableController2 =
      ExpandableController(initialExpanded: false);
  final ExpandableController _expandableController3 =
      ExpandableController(initialExpanded: false);
  final ExpandableController _expandableController4 =
      ExpandableController(initialExpanded: false);
  final ExpandableController _expandableController5 =
      ExpandableController(initialExpanded: false);

  
  final StopWatchTimer _timerA = StopWatchTimer();
  final StopWatchTimer _timerB = StopWatchTimer();
  final StopWatchTimer _timerC = StopWatchTimer();
  final StopWatchTimer _timerD = StopWatchTimer();
  final StopWatchTimer _timerE = StopWatchTimer();

  @override
  void dispose() {
    _timerA.dispose();
    _timerB.dispose();
    _timerC.dispose();
    _timerD.dispose();
    _timerE.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        backgroundColor: const Color(0xFF308D46), 
        automaticallyImplyLeading: false, 
        title: const Align(
          alignment: Alignment.center,
          child: Text(
         
            'Fitness App', 
            style: TextStyle(
              fontSize: 30.0,
              color: Colors.white,
            ),
          ),
        ),
        elevation: 2.0, 
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const Padding(
            padding: EdgeInsets.all(10.0),
            child: Text(
              'Select Exercise',
              style: TextStyle(
                color: Color(0xFF308D46),
                fontSize: 20.0,
              ),
            ),
          ),
          ExerciseWidget(
              expandableController: _expandableController1,
              timer: _timerA,
              title: "Walk",
              iconData: Icons.directions_walk), 
        
          ExerciseWidget(
              expandableController: _expandableController2,
              timer: _timerB,
              title: "Swim",
              iconData: Icons.pool),
         
          ExerciseWidget(
              expandableController: _expandableController3,
              timer: _timerC,
              title: "Gymnastics",
              iconData: Icons.sports_gymnastics_outlined),
        
          ExerciseWidget(
              expandableController: _expandableController4,
              timer: _timerD,
              title: "Running",
              iconData: Icons.run_circle_outlined),
         
          ExerciseWidget(
              expandableController: _expandableController5,
              timer: _timerE,
              title: "Cycling",
              iconData: Icons.directions_bike_outlined), 
        ],
      ),
    );
  }
}
