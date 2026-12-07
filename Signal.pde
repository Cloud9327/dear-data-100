class Signal {

  String date;
  String sender;
  String signal;

  int intensity;
  int misread;

  float x;
  float y;

  float vx;
  float vy;

  Signal(
    String d,
    String se,
    String si,
    int i,
    int m
    ) {

    date = d;
    sender = se;
    signal = si;

    intensity = i;
    misread = m;

    x = random(width);
    y = random(height);

    vx = random(-0.6, 0.6);
    vy = random(-0.6, 0.6);
  }

  // Returns the node's diameter based on its intensity
  float getSize() {
    return map(intensity, 1, 5, 12, 40);
  }

  void move(boolean isLocked) {

    if (over() || isLocked) return;

    x += vx;
    y += vy;

    if (x < 0 || x > width) {
      vx *= -1;
    }

    if (y < 0 || y > height) {
      vy *= -1;
    }
  }

  void display() {

    float nodeSize = getSize();

    if (over()) {
      nodeSize *= 1.4;
    }

    color nodeColor;

    if (sender.equalsIgnoreCase("human")) {

      nodeColor = color(0, 220, 255);

    } else {

      nodeColor = color(255, 170, 30);
    }

    noStroke();

    fill(nodeColor, 35);

    ellipse(
      x,
      y,
      nodeSize * 3,
      nodeSize * 3
      );

    fill(nodeColor);

    ellipse(
      x,
      y,
      nodeSize,
      nodeSize
      );

    if (misread == 1) {

      noFill();

      stroke(255, 60, 60);

      float pulse =
        nodeSize +
        sin(frameCount * 0.12f) * 8;

      ellipse(
        x,
        y,
        pulse + 15,
        pulse + 15
        );
    }

    if (over()) {

      noFill();

      stroke(255);

      strokeWeight(2);

      ellipse(
        x,
        y,
        nodeSize + 12,
        nodeSize + 12
        );

      strokeWeight(1);
    }
  }

  boolean over() {
    return dist(mouseX, mouseY, x, y) < getSize() / 2;
  }
}
