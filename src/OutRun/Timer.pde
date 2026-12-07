// Nidhi Nambudripad

Timer spawnTimer;
// Reusable Timer Class

char screen = 's';  // start, play, game over, win
int score = 0;
int duration = 5000;

class Timer {
  int startTime; 
  int totalTime; 
  
  // Constructor to set the timer length
  Timer(int tempTotalTime) {
    totalTime = tempTotalTime;
  }
  
  // Start or reset the timer
  void start() {
    startTime = millis();
  }
  
  // Check if the requested time has elapsed
  boolean isFinished() { 
    int passedTime = millis() - startTime;
    if (passedTime > totalTime) {
      return true;
    } else {
      return false;
    }
    

 }
 int getRemainingSeconds() {
 int passedTime = millis() - startTime;
 int remainingMillis = max(0, totalTime - passedTime);
 return ceil(remainingMillis / 1000.0);
 }
  }

 }
  }

