PFont font;
ArrayList<Word> words = new ArrayList<Word>();

void setup() {
  size(800, 500);
  font = createFont("SansSerif", 32);
  textFont(font);
  
  loadText();
}

void draw() {
  // Outer red border
  background(200, 20, 20);
  
  // Middle green square
  fill(20, 120, 45);
  noStroke();
  rect(25, 25, width - 50, height - 50);
  
  // Inner white square
  fill(255);
  rect(45, 45, width - 90, height - 90);
  
  // Move and draw every word
  for (int i = 0; i < words.size(); i++) {
    Word w = words.get(i);
    w.move();
    w.drawWord();
  }
}

void loadText() {
  String[] lines = loadStrings("greeting.txt");
  
  // Make greeting.txt automatically if it is missing
  if (lines == null) {
    lines = new String[4];
    lines[0] = "Happy Holidays!";
    lines[1] = "Wishing you a great year ahead,";
    lines[2] = "full of good times and zero bugs.";
    lines[3] = "- Denis";
    saveStrings("greeting.txt", lines);
  }
  
  float x = 75;
  float y = 130;
  float space = textWidth(" ");
  
  for (int i = 0; i < lines.length; i++) {
    String[] lineWords = split(lines[i], ' ');
    x = 75;
    
    for (int j = 0; j < lineWords.length; j++) {
      String wText = lineWords[j];
      float wWidth = textWidth(wText);
      
      // Go to next line if the word is too wide
      if (x + wWidth > width - 75) {
        x = 75;
        y = y + 45;
      }
      
      words.add(new Word(wText, x, y));
      x = x + wWidth + space;
    }
    
    y = y + 45; // Next line
  }
}

void mousePressed() {
  for (int i = 0; i < words.size(); i++) {
    words.get(i).scatter();
  }
}

class Word {
  ArrayList<Letter> letters = new ArrayList<Letter>();
  
  Word(String wordText, float startX, float startY) {
    float x = startX;
    for (int i = 0; i < wordText.length(); i++) {
      char c = wordText.charAt(i);
      letters.add(new Letter(c, x, startY));
      x = x + textWidth(c);
    }
  }
  
  void move() {
    for (int i = 0; i < letters.size(); i++) {
      letters.get(i).move();
    }
  }
  
  void drawWord() {
    for (int i = 0; i < letters.size(); i++) {
      letters.get(i).drawLetter();
    }
  }
  
  void scatter() {
    for (int i = 0; i < letters.size(); i++) {
      letters.get(i).scatter();
    }
  }
}

class Letter {
  char c;
  float x, y;
  float targetX, targetY;
  float angle;
  color col;
  
  Letter(char letterChar, float tx, float ty) {
    c = letterChar;
    targetX = tx;
    targetY = ty;
    
    // Pick red or green
    if (random(1) < 0.5) {
      col = color(190, 20, 20);
    } else {
      col = color(20, 120, 45);
    }
    
    scatter();
  }
  
  void scatter() {
    x = random(width);
    y = random(height);
    angle = random(-TWO_PI, TWO_PI);
  }
  
  void move() {
    // Move 8% closer to the target position each frame
    x = x + (targetX - x) * 0.08;
    y = y + (targetY - y) * 0.08;
    angle = angle + (0 - angle) * 0.08;
  }
  
  void drawLetter() {
    pushMatrix();
    translate(x, y);
    rotate(angle);
    fill(col);
    text(c, 0, 0);
    popMatrix();
  }
}
