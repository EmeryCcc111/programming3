// Nidhi Nambudripad

class Obstacle {
  int x, y, w, h;
  color c1;

  Obstacle(int x, int y) {
    this.x = x;
    this.y = y;
    w = 40;
    h = 100;
    c1 = color(#624C40);
  }

  void display() {
    pushStyle();
    noStroke();
    fill(0, 40);
    rect(x + 5, y + 5, w, h, 6);

    stroke(35, 25, 20);
    strokeWeight(3);
    fill(c1);
    rect(x, y, w, h, 6);

    // Brick walls
    noStroke();
    fill(255, 35);
    rect(x + 3, y + 3, w - 6, 12, 4);
   
    stroke(45, 33, 27);
    strokeWeight(2);
    line(x + 2, y + h/3, x + w - 2, y + h/3);
    line(x + 2, y + 2*h/3, x + w - 2, y + 2*h/3);
    popStyle();
  }
}
