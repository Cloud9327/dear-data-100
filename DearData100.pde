// =============================================================
//  Dear Data 100 — Dog & Human Communication
//  IN1007 #CreativeCoding
//
//  Each dot is one "communication signal" between me and my dog,
//  loaded from data/signals.csv (100 rows -> 100 Signal objects).
//
//  Controls:
//    Hover  -> preview a signal's card
//    Click  -> lock a signal (click empty space to unlock)
//    's'    -> save a screenshot (sketch.png)
// =============================================================

Table table;

// ArrayList holds all 100 Signal objects in one list so I can loop
// through them, and it can grow as I add to it.
ArrayList<Signal> signals;

Signal hovered;   // the Signal under the mouse
Signal locked;    // the Signal I clicked on


// -------------------------------------------------------------
//  SETUP
// -------------------------------------------------------------
void setup() {
  size(1400, 900);
  smooth(8);
  randomSeed(1);

  signals = new ArrayList<Signal>();

  table = loadTable("signals.csv", "header");
  println("Rows loaded: " + table.getRowCount());   // should print 100

  // CODING — Creating the objects:
  // For each CSV row I create a new Signal object. The row's data is
  // passed into the constructor and stored inside the object.
  for (TableRow row : table.rows()) {
    signals.add(new Signal(
      row.getString("date"),
      row.getString("sender"),
      row.getString("signal"),
      row.getInt("intensity"),
      row.getInt("misread")
    ));
  }
}


// -------------------------------------------------------------
//  DRAW
// -------------------------------------------------------------
void draw() {
  // SCAMPER — Put to another use:
  // A dark night-sky background is usually used for space or science
  // visuals. I put it to another use for everyday moments with my dog,
  // to make small interactions feel bigger and more meaningful.
  background(8, 12, 30);
  strokeWeight(1);

  hovered = null;

  drawBackgroundParticles();
  drawNetworkLines();

  // CODING — Using the objects:
  // Each Signal moves and draws itself using its OWN data.
  for (Signal s : signals) {
    s.move(s == locked);
    s.display();

    if (s.over()) {
      hovered = s;
    }
  }

  // A locked signal takes priority over a hovered one.
  Signal current = (locked != null) ? locked : hovered;

  if (current != null) {
    drawCard(current);   // passing a whole Signal object into a function
  }

  drawLegend();
}


// -------------------------------------------------------------
//  NETWORK LINES
// -------------------------------------------------------------
// SCAMPER — Combine:
// I combined a normal data chart with a network / constellation map.
// Signals that drift close together get joined by a line, to show that
// communication between me and my dog is connected, not separate moments.
void drawNetworkLines() {
  for (int i = 0; i < signals.size(); i++) {
    Signal a = signals.get(i);

    for (int j = i + 1; j < signals.size(); j++) {
      Signal b = signals.get(j);

      if (dist(a.x, a.y, b.x, b.y) < 120) {
        boolean highlight = a.over() || b.over();
        stroke(255, highlight ? 100 : 15);
        line(a.x, a.y, b.x, b.y);
      }
    }
  }
}


// -------------------------------------------------------------
//  INPUT
// -------------------------------------------------------------
// SCAMPER — Rearrange:
// Normally a chart shows everything at once in a fixed order. I rearranged
// it so the viewer explores it themselves: hover or click to discover
// each moment.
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


// -------------------------------------------------------------
//  INFO CARD
// -------------------------------------------------------------
// CODING: receives ONE Signal object and reads the data stored in its
// fields: signal, sender, intensity, date, misread.
//
// SCAMPER — Adapt:
// I adapted the original Dear Data postcards. On the postcards, the front
// is the drawing and the back explains it. Here, the dots are the drawing,
// and hovering "flips the card" to show the story behind each moment.
void drawCard(Signal s) {
  noStroke();

  // Card background
  fill(20, 25, 50, 240);
  rect(20, 20, 380, 260, 20);

  // Title
  fill(255);
  textSize(22);
  text("COMMUNICATION SIGNAL", 40, 60);

  textSize(14);

  // Signal
  fill(180);
  text("Signal", 40, 105);
  fill(255);
  text(s.signal, 40, 125);

  // Sender
  fill(180);
  text("Sender", 40, 165);
  fill(255);
  text(s.sender, 40, 185);

  // Intensity
  // SCAMPER — Substitute:
  // Instead of writing "intensity: 3", I substituted the number with
  // 5 dots that light up like a rating, so it's quicker to read.
  fill(180);
  text("Intensity", 40, 225);

  for (int i = 0; i < 5; i++) {
    if (i < s.intensity) {
      fill(0, 220, 255);
    } else {
      fill(80);
    }
    ellipse(140 + i * 20, 220, 12, 12);
  }

  // Date
  fill(180);
  text("Date", 40, 255);
  fill(255);
  text(s.date, 140, 255);

  // Misread / understood
  if (s.misread == 1) {
    fill(255, 80, 80);
    text("MISREAD SIGNAL", 230, 255);
  } else {
    fill(100, 255, 150);
    text("UNDERSTOOD", 230, 255);
  }
}


// -------------------------------------------------------------
//  LEGEND
// -------------------------------------------------------------
// SCAMPER — Eliminate:
// I eliminated text labels from the main visual: no names or numbers on
// the dots. Everything is shown with colour and size, and this small
// legend is the only key you need. This keeps the screen clean even with
// 100 data items.
void drawLegend() {
  noStroke();
  textSize(12);

  fill(255);
  text("Communication Ecosystem", 20, height - 90);
  text("Size = Intensity",        20, height - 70);

  // Human
  fill(0, 220, 255);
  ellipse(30, height - 45, 12, 12);
  fill(255);
  text("Human", 45, height - 40);

  // Dog
  fill(255, 170, 30);
  ellipse(120, height - 45, 12, 12);
  fill(255);
  text("Dog", 135, height - 40);

  // Misread
  noFill();
  stroke(255, 50, 50);
  ellipse(220, height - 45, 18, 18);
  noStroke();
  fill(255);
  text("Misread", 235, height - 40);
}


// -------------------------------------------------------------
//  BACKGROUND PARTICLES
// -------------------------------------------------------------
// SCAMPER — Put to another use (continued):
// These drifting particles are like stars or dust. They make the whole
// sketch feel like a living "ecosystem" instead of a flat chart.
void drawBackgroundParticles() {
  stroke(255, 12);

  for (int i = 0; i < 150; i++) {
    float x = (frameCount * 0.15f + i * 37) % width;
    float y = (i * 67) % height;
    point(x, y);
  }
}
