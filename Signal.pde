// =============================================================
//  Signal class
//
//  A class is a BLUEPRINT; an object is one thing built from it.
//  "Signal" describes one communication moment between me and my
//  dog. In setup() I use this blueprint to create 100 Signal
//  objects, one per CSV row.
// =============================================================
class Signal {

  // -----------------------------------------------------------
  //  FIELDS
  // -----------------------------------------------------------
  // Data each object stores (one row of my CSV)
  String date;
  String sender;
  String signal;
  int intensity;
  int misread;

  // Each object also has its own position and speed for the animation
  float x, y;
  float vx, vy;


  // -----------------------------------------------------------
  //  CONSTRUCTOR
  // -----------------------------------------------------------
  // Runs every time "new Signal(...)" is called. It takes the row's
  // values and stores them in this object's fields.
  Signal(String d, String se, String si, int i, int m) {
    date      = d;
    sender    = se;
    signal    = si;
    intensity = i;
    misread   = m;

    // SCAMPER — Rearrange:
    // Instead of putting the signals in date order like a timeline, I
    // rearranged them into random positions, because communication with
    // my dog doesn't feel like a straight line. It's scattered through
    // every day.
    x = random(width);
    y = random(height);

    vx = random(-0.6, 0.6);
    vy = random(-0.6, 0.6);
  }


  // -----------------------------------------------------------
  //  SIZE
  // -----------------------------------------------------------
  // Returns the node's diameter based on its intensity.
  // map() converts intensity from the range 1–5 into a size of
  // 12–40 px. Intensity 1 = 12 px, intensity 5 = 40 px.
  //
  // SCAMPER — Substitute / Magnify:
  // I substituted the intensity number with SIZE. Stronger reactions
  // are magnified into bigger dots, so you can spot the strongest
  // moments instantly.
  float getSize() {
    return map(intensity, 1, 5, 12, 40);
  }


  // -----------------------------------------------------------
  //  MOVE
  // -----------------------------------------------------------
  // Moves the object a little each frame and bounces off the edges.
  //
  // SCAMPER — Modify:
  // I modified a normal still chart by making the data move.
  // Communication with my dog is always happening, so I wanted the
  // sketch to feel alive, not frozen.
  void move(boolean isLocked) {
    // If the mouse is on it or it's been clicked, 'return' exits early,
    // so the node stays still and easy to read.
    if (over() || isLocked) return;

    x += vx;
    y += vy;

    if (x < 0 || x > width)  vx *= -1;
    if (y < 0 || y > height) vy *= -1;
  }


  // -----------------------------------------------------------
  //  DISPLAY
  // -----------------------------------------------------------
  // Each object draws ITS OWN data:
  //   sender -> colour, intensity -> size, misread -> red ring
  void display() {
    float nodeSize = getSize();
    boolean hovering = over();

    if (hovering) {
      nodeSize *= 1.4;
    }

    // SCAMPER — Substitute:
    // I substituted the sender's name with colour. Blue is me, cool
    // and calm. Orange is my dog, warm and energetic like her personality.
    color nodeColor;
    if (sender.equalsIgnoreCase("human")) {
      nodeColor = color(0, 220, 255);
    } else {
      nodeColor = color(255, 170, 30);
    }

    // SCAMPER — Magnify:
    // Each dot has a soft glow three times its size, like each signal
    // gives off energy that spreads to the other one.
    noStroke();
    fill(nodeColor, 35);
    ellipse(x, y, nodeSize * 3, nodeSize * 3);

    // Main dot
    fill(nodeColor);
    ellipse(x, y, nodeSize, nodeSize);

    // SCAMPER — Magnify:
    // Misreads are the most interesting part of my data: the moments we
    // didn't understand each other. A pulsing red ring makes your eye go
    // straight to them.
    if (misread == 1) {
      float pulse = nodeSize + sin(frameCount * 0.12f) * 8;

      noFill();
      stroke(255, 60, 60);
      ellipse(x, y, pulse + 15, pulse + 15);
    }

    // White hover ring
    if (hovering) {
      noFill();
      stroke(255);
      strokeWeight(2);
      ellipse(x, y, nodeSize + 12, nodeSize + 12);
      strokeWeight(1);
    }
  }


  // -----------------------------------------------------------
  //  HOVER CHECK
  // -----------------------------------------------------------
  // Returns true if the mouse is inside this object's circle.
  // dist() measures the distance from the mouse to the node's centre.
  boolean over() {
    return dist(mouseX, mouseY, x, y) < getSize() / 2;
  }
}
