import 'package:fitness_app/stopwatch.dart';
import 'package:flutter/material.dart';
import 'package:expandable/expandable.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';

class ExerciseWidget extends StatelessWidget {
  const ExerciseWidget({
    super.key,
    required ExpandableController expandableController,
    required StopWatchTimer timer,
    required String title,
    required IconData iconData,
  })  : _expandableController = expandableController,
        _timer = timer,
        title = title,
        iconData = iconData;
  final ExpandableController _expandableController; 
  
  final StopWatchTimer _timer;
 
  final String title; 
  final IconData iconData; 

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.infinity,
        color: Colors.white,
        child: ExpandableNotifier(
          controller: _expandableController,
          child: ExpandablePanel(
            header: Center(
              child: Text(
                title, 
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
              ),
            ),
            collapsed: Center(
                child: Icon(
              iconData, 
              size: 80,
            )),
            expanded: StopWatchWidget(timer: _timer), 
            theme: const ExpandableThemeData(
              tapHeaderToExpand: true, 
              tapBodyToExpand: false,
              tapBodyToCollapse: false,
              headerAlignment: ExpandablePanelHeaderAlignment.center,
              hasIcon: true, 
            ),
          ),
        ),
      ),
    );
  }
}
