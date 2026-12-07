//Dennis Tokhtuev


Player p1;
Player p2;
Obstacle o1;
Obstacle o2;

float x, y;
float speed = 4;
boolean wPressed, aPressed, sPressed, dPressed;
int playStartedAt;
void setup() {
  size(800, 800, P3D);
  p1 = new Player();
  p2 = new Player();
  o1 = new Obstacle(200, 200);
  o2 = new Obstacle(150, 150);
  x = width/2;
  y = height/2;
  spawnTimer = new Timer(duration);
}

void draw() {
  background(#FFFBF1);
  o1.display();
  o2.display();

  //if (wPressed) y -= speed;
  //if (sPressed) y += speed;
  //if (aPressed) x -= speed;
  //if (dPressed) x += speed;
  p1.display();
  p2.display();
  fill(0);
  //pushMatrix();
  //translate(x, y, 0);
  //fill(100, 150, 255);
  //box(50);
  //popMatrix();
  textSize(20);

  switch (screen) {
  case 's':
    drawStart();
    break;
  case 'p':
    drawPlay();
    break;
  case 'g':
    drawGameOver();
    break;
  case 'w':
    drawWin();
    break;
  }
}
void drawStart() {
  text("Press SPACE to start", 500, 50);
}

void drawPlay() {
  drawScorePanel();
  text("Time left: " + spawnTimer.getRemainingSeconds(), 500, 120);
  if (spawnTimer.isFinished()) {
    screen = 'g';
  }
}

void drawScorePanel() {
  text("Score: " + score, 500, 85);
}

void drawGameOver() {
  text("Game Over. Final score: " + score, 30, 50);
}

void drawWin() {
  text("You win! Final score: " + score, 30, 50);
}








void keyPressed() {
  if (key == 'w') {
    p1.move('w');
  } else if (key == 's') {
    p1.move('s');
  } else if (key == 'a') {
    p1.move('a');
  } else if (key == 'd') {
    p1.move('d');
  }
  spawnTimer.start();


  if (key == 'i') {
    p2.move('i');
  } else if (key == 'k') {
    p2.move('k');
  } else if (key == 'j') {
    p2.move('j');
  } else if (key == 'l') {
    p2.move('l');
  }
  if (screen == 's' && key == ' ') {
    score = 0;
    screen = 'p';
  }
}

void keyReleased() {
  //if (key == 'w' || key == 'W') wPressed = false;
  //if (key == 'a' || key == 'A') aPressed = false;
  //if (key == 's' || key == 'S') sPressed = false;
  //if (key == 'd' || key == 'D') dPressed = false;
}
