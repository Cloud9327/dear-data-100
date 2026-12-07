Table table;

ArrayList<Signal> signals;

Signal hovered;
Signal locked;

void setup() {

  size(1400, 900);
  smooth(8);
  randomSeed(1);

  signals = new ArrayList<Signal>();

  table = loadTable("signals.csv", "header");

  println("Rows loaded: " + table.getRowCount());

  for (TableRow row : table.rows()) {

    signals.add(
      new Signal(
        row.getString("date"),
        row.getString("sender"),
        row.getString("signal"),
        row.getInt("intensity"),
        row.getInt("misread")
      )
    );
  }
}

void draw() {

  background(8, 12, 30);
  strokeWeight(1);

  hovered = null;

  drawBackgroundParticles();

  // NETWORK LINES

  for (int i = 0; i < signals.size(); i++) {

    Signal a = signals.get(i);

    for (int j = i + 1; j < signals.size(); j++) {

      Signal b = signals.get(j);

      float d = dist(a.x, a.y, b.x, b.y);

      if (d < 120) {

        stroke(255, 15);

        if (a.over() || b.over()) {
          stroke(255, 100);
        }

        line(a.x, a.y, b.x, b.y);
      }
    }
  }

  // DRAW NODES

  for (Signal s : signals) {

    s.move(s == locked);
    s.display();

    if (s.over()) {
      hovered = s;
    }
  }

  Signal current = locked;

  if (current == null) {
    current = hovered;
  }

  if (current != null) {
    drawCard(current);
  }

  drawLegend();
}

void mousePressed() {

  for (Signal s : signals) {

    if (s.over()) {

      locked = s;
      return;
    }
  }

  locked = null;
}

void keyPressed() {

  if (key == 's') {
    save("sketch.png");
  }
}




void drawCard(Signal s) {

  noStroke();

  fill(20, 25, 50, 240);
  rect(20, 20, 380, 260, 20);

  fill(255);

  textSize(22);
  text("COMMUNICATION SIGNAL", 40, 60);

  textSize(14);

  fill(180);

  text("Signal", 40, 105);

  fill(255);

  text(s.signal, 40, 125);

  fill(180);

  text("Sender", 40, 165);

  fill(255);

  text(s.sender, 40, 185);

  fill(180);

  text("Intensity", 40, 225);

  for (int i = 0; i < 5; i++) {

    if (i < s.intensity) {

      fill(0, 220, 255);

    } else {

      fill(80);
    }

    ellipse(140 + i*20, 220, 12, 12);
  }

  fill(180);

  text("Date", 40, 255);

  fill(255);

  text(s.date, 140, 255);

  if (s.misread == 1) {

    fill(255, 80, 80);

    text("MISREAD SIGNAL", 230, 255);

  } else {

    fill(100, 255, 150);

    text("UNDERSTOOD", 230, 255);
  }
}



void drawLegend() {

  noStroke();

  fill(255);
  textSize(12);

  text("Communication Ecosystem", 20, height - 90);

  text("Size = Intensity", 20, height - 70);

  fill(0, 220, 255);
  ellipse(30, height - 45, 12, 12);

  fill(255);
  text("Human", 45, height - 40);

  fill(255, 170, 30);
  ellipse(120, height - 45, 12, 12);

  fill(255);
  text("Dog", 135, height - 40);

  noFill();
  stroke(255, 50, 50);

  ellipse(220, height - 45, 18, 18);

  fill(255);

  text("Misread", 235, height - 40);
}




void drawBackgroundParticles() {

  stroke(255, 12);

  for (int i = 0; i < 150; i++) {

    float x =
      (frameCount * 0.15f + i * 37) % width;

    float y =
      (i * 67) % height;

    point(x, y);
  }
}
