import 'package:flutter/material.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
class StopWatchWidget extends StatelessWidget {
  const StopWatchWidget({
    super.key,
    required StopWatchTimer timer,
  }) : _timer = timer;
  
  final StopWatchTimer _timer; 

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
    
      stream: _timer.rawTime, 
      initialData: 0,
      builder: (context, snapshot) {
        final value = snapshot.data!;
        
        final displayTime = StopWatchTimer.getDisplayTime(value,
            hours: false, milliSecond: false);
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Text(
              displayTime,
              style: const TextStyle(
                fontSize: 24.0,
              ),
            ),
            SizedBox(
              width: 30,
            ),
    
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: _timer.isRunning ? Colors.red : Colors.green,
                  foregroundColor: Colors.white),
              onPressed: () {
              
                _timer.isRunning ? _timer.onStopTimer() : _timer.onStartTimer();
              },
              child: Text(_timer.isRunning ? 'Stop' : 'Start'),
            ),
          ],
        );
      },
    );
  }
}