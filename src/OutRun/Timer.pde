// Nidhi Nambudripad

Timer spawnTimer;
char screen = 's';  // start, play, game over, win
int score = 0;
int duration = 30000; // 30 seconds

class Timer {
  int startTime;
  int totalTime;
 
  Timer(int tempTotalTime) {
    totalTime = tempTotalTime;
  }
 
  void start() {
    startTime = millis();
  }
 
  boolean isFinished() {
    int passedTime = millis() - startTime;
    return passedTime >= totalTime;
  }
 
  int getRemainingSeconds() {
    int passedTime = millis() - startTime;
    int remainingMillis = max(0, totalTime - passedTime);
    return ceil(remainingMillis / 1000.0);
  }
}
