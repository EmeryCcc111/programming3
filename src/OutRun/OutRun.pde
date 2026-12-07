//Dennis Tokhtuev

Player p1;
Player p2;
Obstacle o1;
Obstacle o2;

boolean p1IsIt = true;
int tagCooldown = 0; // No retagging



void resetGame() {
  // P1 on left, P2 on right
  p1 = new Player(100, 380, color(#D93829), color(#2B2D42), "P1");
  p2 = new Player(650, 380, color(#1D84B5), color(#FFD166), "P2");

  // Put Obstacles in middle area
  o1 = new Obstacle(300, 220);
  o2 = new Obstacle(460, 440);

  p1IsIt = true;
  score = 0;
  tagCooldown = 0;
}

void draw() {
  background(#FFFBF1);

  o1.display();
  o2.display();

  p1.display(p1IsIt);
  p2.display(!p1IsIt);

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
    drawGameOver();
    break;
  }
}

void drawStart() {
  pushStyle();
  fill(25, 25, 35, 210);
  noStroke();
  rect(180, 40, 440, 115, 16);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(28);
  text("2-PLAYER TAG", width/2, 75);
  textSize(16);
  fill(#FFD166);
  text("P1: WASD   |   P2: IJKL   |   Press SPACE to Start", width/2, 118);
  popStyle();
}

void drawPlay() {
  // Tag when players hit each other
  if (tagCooldown > 0) {
    tagCooldown--;
  } else if (p1.isTouching(p2)) {
    p1IsIt = !p1IsIt; // Changes who is "IT"
    score++;           
    tagCooldown = 45;   
  }

  // Top HUD bar
  pushStyle();
  fill(25, 25, 35, 220);
  noStroke();
  rect(220, 15, 360, 55, 12);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(20);
  String itText = p1IsIt ? "P1 is IT!" : "P2 is IT!";
  text(itText + "   |   Time: " + spawnTimer.getRemainingSeconds() + "s", width/2, 42);
  popStyle();

  // End game when 30 seconds are over
  if (spawnTimer.isFinished()) {
    screen = 'g';
  }
}

void drawGameOver() {
  pushStyle();
  fill(20, 22, 30, 215);
  noStroke();
  rect(0, 0, width, height);

  // End screen
  fill(#FFFBF1);
  stroke(#FFD166);
  strokeWeight(4);
  rect(175, 230, 450, 320, 20);

  textAlign(CENTER, CENTER);

  // Player that's not "IT" when 30s timer runs out wins
  fill(#D93829);
  textSize(36);
  text("TIME'S UP!", width/2, 285);

  fill(30);
  textSize(28);
  String winner = p1IsIt ? "Player 2 Wins!" : "Player 1 Wins!";
  text(winner, width/2, 345);

  fill(90);
  textSize(18);
  text("Total Tags: " + score, width/2, 395);

  // Restart prompt
  fill(#1D84B5);
  textSize(20);
  text("Press SPACE to Play Again", width/2, 475);
  popStyle();
}

void keyPressed() {
  if (screen == 'p') {
    if (key == 'w') p1.move('w', o1, o2);
    else if (key == 's') p1.move('s', o1, o2);
    else if (key == 'a') p1.move('a', o1, o2);
    else if (key == 'd') p1.move('d', o1, o2);

    if (key == 'i') p2.move('i', o1, o2);
    else if (key == 'k') p2.move('k', o1, o2);
    else if (key == 'j') p2.move('j', o1, o2);
    else if (key == 'l') p2.move('l', o1, o2);
  }

  // Start from start screen or restart from end screen
  if ((screen == 's' || screen == 'g' || screen == 'w') && key == ' ') {
    resetGame();
    screen = 'p';
    spawnTimer.start();
  }
}
void setup() {
  size(800, 800, P3D);
  resetGame();
  spawnTimer = new Timer(duration);
}
void keyReleased() {
}
