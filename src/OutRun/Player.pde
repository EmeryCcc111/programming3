// Emery Carter

class Player {
  int x, y, w, h;
  color mainColor, accentColor;
  String name;
  int facingX = 1;
  int facingY = 0;

  Player(int startX, int startY, color mainC, color accentC, String playerName) {
    x = startX;
    y = startY;
    w = 48;
    h = 48;
    mainColor = mainC;
    accentColor = accentC;
    name = playerName;
  }

  void display(boolean isIt) {
    pushStyle();
    float cx = x + w / 2.0;
    float cy = y + h / 2.0;

    if (isIt) {
      noFill();
      stroke(#FF3B30);
      strokeWeight(3);
      float pulse = sin(millis() * 0.01) * 4;
      ellipse(cx, cy, w + 16 + pulse, h + 16 + pulse);
    }
    
    noStroke();
    fill(0, 45);
    ellipse(cx, y + h + 2, w * 0.85, 12);

    // Player main body
    stroke(25);
    strokeWeight(3);
    fill(mainColor);
    rect(x + 4, y + 6, w - 8, h - 8, 14);

    // Player headband
    fill(accentColor);
    noStroke();
    rect(x + 6, y + 14, w - 12, 13, 6);

    // Player eyes
    float eyeShiftX = facingX * 2.5;
    float eyeShiftY = facingY * 2.0;
   
    fill(255);
    stroke(25);
    strokeWeight(2);
    ellipse(cx - 8 + eyeShiftX, y + 20 + eyeShiftY, 10, 11);
    ellipse(cx + 8 + eyeShiftX, y + 20 + eyeShiftY, 10, 11);

    fill(20);
    noStroke();
    ellipse(cx - 8 + eyeShiftX * 1.4, y + 20 + eyeShiftY * 1.4, 4.5, 5.5);
    ellipse(cx + 8 + eyeShiftX * 1.4, y + 20 + eyeShiftY * 1.4, 4.5, 5.5);

    fill(255);
    ellipse(cx - 9 + eyeShiftX, y + 18 + eyeShiftY, 2, 2);
    ellipse(cx + 7 + eyeShiftX, y + 18 + eyeShiftY, 2, 2);

    fill(30);
    textAlign(CENTER, BOTTOM);
    textSize(13);
    text(isIt ? name + " [IT]" : name, cx, y - 4);
    popStyle();
  }

  void move(char dir, Obstacle ob1, Obstacle ob2) {
    int step = 30;
    int nextX = x;
    int nextY = y;

    if (dir == 'w' || dir == 'i') {
      nextY -= step;
      facingX = 0; facingY = -1;
    } else if (dir == 's' || dir == 'k') {
      nextY += step;
      facingX = 0; facingY = 1;
    } else if (dir == 'a' || dir == 'j') {
      nextX -= step;
      facingX = -1; facingY = 0;
    } else if (dir == 'd' || dir == 'l') {
      nextX += step;
      facingX = 1; facingY = 0;
    }

    // Keep inside the screen bounds
    nextX = constrain(nextX, 0, width - w);
    nextY = constrain(nextY, 0, height - h);

    // Only apply the move if the new box does not overlap either obstacle
    if (!hitsObstacle(nextX, nextY, ob1) && !hitsObstacle(nextX, nextY, ob2)) {
      x = nextX;
      y = nextY;
    }
  }

  // collision check
  boolean hitsObstacle(int testX, int testY, Obstacle ob) {
    return testX < ob.x + ob.w &&
           testX + w > ob.x &&
           testY < ob.y + ob.h &&
           testY + h > ob.y;
  }

  // Check if one player is touching the other player
  boolean isTouching(Player other) {
    return x < other.x + other.w &&
           x + w > other.x &&
           y < other.y + other.h &&
           y + h > other.y;
  }
}
