// Nidhi Nambudripad

class Obstacle {
  // Member Variable
  int x, y, w, h;
  color c1;
  PImage p1;

  // Constructor
  Obstacle(int x, int y) {
    this.x = x;
    this.y = y;
    w = 50;
    h = 50;
    c1 = color(#624C40);
    p1 = loadImage("Brick.png");
  }

  // Member Methods
  // This is what I was responsible for coding.
  void display() {
    // TODO: add image and remove rect
    // image(p1,x,y);
    fill(c1);
    rect(x, y, w-20, h+40);
  }
}
