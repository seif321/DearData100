String dataFile = "Observations.csv";
Observation[] observations;

void setup() {
  size(840, 1800);
  background(247, 244, 237);
  textSize(15);

  Table data = loadTable(dataFile, "header");
  observations = new Observation[data.getRowCount()];

  for (int i = 0; i < observations.length; i++) {
    TableRow row = data.getRow(i);
    observations[i] = new Observation(row.getInt("day"),
      row.getString("reason"), row.getString("planned"));
  }

  fill(35);
  textSize(30);
  text("Why do I pick up my phone?", 30, 35);
  textSize(15);
  if (dataFile.equals("demo.csv")) {
    text("DEMONSTRATION", 40, 72);
  }
  text(observations.length + " pickups | Read left to right, top to bottom", 40, 98);

  legendItem("message", 40, 130);
  legendItem("study", 220, 130);
  legendItem("entertainment", 400, 130);
  legendItem("other", 620, 130);
  fill(35);
  text("Filled button = planned    Empty button = unplanned", 40, 166);

  for (int i = 0; i < observations.length; i++) {
    int x = 78 + (i % 10) * 76;
    int y = 215 + (i / 10) * 63;
    observations[i].display(x, y);
  }
  println("Observations displayed: " + observations.length);
  noLoop();
}

// Return a colour for each reason.
int screenColour(String reason) {
  if (reason.equals("message")) {
    return color(76, 147, 181);
  } else if (reason.equals("study")) {
    return color(83, 158, 112);
  } else if (reason.equals("entertainment")) {
    return color(229, 153, 75);
  } else {
    return color(163, 132, 192);
  }
}

void legendItem(String reason, int x, int y) {
  stroke(35);
  fill(screenColour(reason));
  rect(x, y - 13, 17, 17);
  fill(35);
  text(reason, x + 25, y);
}

class Observation {
  int day;
  String reason;
  String planned;

  Observation(int d, String r, String p) {
    day = d;
    reason = r;
    planned = p;
  }

  void display(int x, int y) {
    stroke(35);
    fill(255);
    rect(x - 15, y - 24, 30, 42, 4);
    fill(screenColour(reason));
    rect(x - 11, y - 20, 22, 28, 2);

    if (planned.equals("yes")) {
      fill(35);
    } else {
      noFill();
    }
    ellipse(x, y + 13, 5, 5);

    fill(35);
    textSize(11);
    textAlign(CENTER);
    text("Day " + day, x, y + 31);
    textAlign(LEFT);
  }
}
