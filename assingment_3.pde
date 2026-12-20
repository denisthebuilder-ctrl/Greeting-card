PFont cardFont;
ArrayList<Word> words = new ArrayList<Word>();
float fontSize = 32;
float margin = 60;
float lineHeight = 48;

void setup() {
  size(800, 500);
  cardFont = createFont("SansSerif", fontSize);
  textFont(cardFont);
  textAlign(LEFT, BASELINE);
  
  loadGreeting("greeting.txt");
}

void draw() {
  background(25, 28, 38);
  
  // Card border
  noFill();
  stroke(255, 200, 100, 120);
  strokeWeight(2);
  rect(25, 25, width - 50, height - 50, 12);
  
  for (Word w : words) {
    w.update();
    w.display();
  }
}

void loadGreeting(String filename) {
  words.clear();
  String[] lines = loadStrings(filename);
  
  // Auto-create greeting.txt if it doesn't exist yet
  if (lines == null) {
    lines = new String[] {
      "Happy Holidays!",
      "Wishing you a great year ahead,",
      "full of good times and zero bugs.",
      "- Denis"
    };
    saveStrings(filename, lines);
  }
  
  float currentY = margin + fontSize + 40;
  float spaceWidth = textWidth(" ");
  
  for (String line : lines) {
    String[] tokens = splitTokens(line, " ");
    float currentX = margin;
    
    for (String t : tokens) {
      float wordWidth = textWidth(t);
      
      if (currentX + wordWidth > width - margin) {
        currentX = margin;
        currentY += lineHeight;
      }
      
      words.add(new Word(t, currentX, currentY));
      currentX += wordWidth + spaceWidth;
    }
    currentY += lineHeight;
  }
}

void mousePressed() {
  for (Word w : words) {
    w.scatter();
  }
}

class Word {
  ArrayList<Letter> letters = new ArrayList<Letter>();
  
  Word(String textStr, float startX, float startY) {
    float xOffset = startX;
    for (int i = 0; i < textStr.length(); i++) {
      char c = textStr.charAt(i);
      letters.add(new Letter(c, xOffset, startY));
      xOffset += textWidth(c);
    }
  }
  
  void update() {
    for (Letter l : letters) {
      l.update();
    }
  }
  
  void display() {
    for (Letter l : letters) {
      l.display();
    }
  }
  
  void scatter() {
    for (Letter l : letters) {
      l.scatter();
    }
  }
}

class Letter {
  char c;
  float targetX, targetY;
  float x, y;
  float angle;
  float speed;
  color col;
  
  Letter(char c, float targetX, float targetY) {
    this.c = c;
    this.targetX = targetX;
    this.targetY = targetY;
    this.speed = random(0.04, 0.09);
    this.col = color(255, random(210, 255), random(170, 230));
    scatter();
  }
  
  void scatter() {
    x = random(width);
    y = random(height);
    angle = random(-TWO_PI, TWO_PI);
  }
  
  void update() {
    x = lerp(x, targetX, speed);
    y = lerp(y, targetY, speed);
    angle = lerp(angle, 0, speed);
  }
  
  void display() {
    pushMatrix();
    translate(x, y);
    rotate(angle);
    fill(col);
    noStroke();
    text(c, 0, 0);
    popMatrix();
  }
}
