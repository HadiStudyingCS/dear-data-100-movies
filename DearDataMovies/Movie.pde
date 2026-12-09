class Movie {
  String title, emotion, memory, location, recommendTo, note;
  int year;
  float rating;
  float x, y;          
  boolean favourite;   

  Movie(String title, int year, float rating, String emotion, String memory,
        String location, String recommendTo, String note) {
    this.title = title;
    this.year = year;
    this.rating = rating;
    this.emotion = emotion;
    this.memory = memory;
    this.location = location;
    this.recommendTo = recommendTo;
    this.note = note;
    if (title.equals("The Shawshank Redemption")) {
      favourite = true;
    } else {
      favourite = false;
    }
  }

  float diameter() {
    return map(rating, 1, 10, 12, 40);
  }

  boolean isHovered(float mx, float my) {
    return dist(mx, my, x, y) < diameter() / 2;
  }

  color emotionColour() {
    for (int i = 0; i < emotions.length; i++) {
      if (emotions[i].equals(emotion)) {
        return emotionColours[i];
      }
    }
    return color(200);
  }

  void displayGlow() {
    if (favourite) {
      noStroke();
      for (int i = 6; i > 0; i--) {
        fill(255, 210, 90, 30);
        float g = diameter() + i * 10;
        ellipse(x, y, g, g);
      }
    }
  }

  void display(boolean isHover) {
    float d = diameter();
    if (isHover) {
      d = d * 1.25; 
    }

    if (favourite) {
      stroke(255, 215, 100);
      strokeWeight(3);
    } else {
      stroke(30, 22, 18);
      strokeWeight(2);
    }
    fill(emotionColour());
    ellipse(x, y, d, d);

    noStroke();
    fill(film);
    float gap = d * 0.28;   
    float hole = d * 0.18;   
    ellipse(x, y - gap, hole, hole);  
    ellipse(x, y + gap, hole, hole); 
    ellipse(x - gap, y, hole, hole);  
    ellipse(x + gap, y, hole, hole);  

    fill(paper);
    ellipse(x, y, d * 0.15, d * 0.15);

    fill(paper);
    textSize(11);
    textAlign(LEFT, CENTER);
    text(year, x + diameter() / 2 + 6, y);
  }
}
