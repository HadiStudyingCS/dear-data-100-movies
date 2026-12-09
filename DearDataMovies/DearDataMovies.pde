Table table;
ArrayList<Movie> movies = new ArrayList<Movie>();

String[] emotions = {"thrilled", "inspired", "comforted", "laughed", "cried",
                     "heartbroken", "scared", "nostalgic", "bored"};
color[] emotionColours;

boolean sortByRating = false;  
Movie hovered = null;          

int cols = 10;
float topMargin = 40;
float rowHeight = 48;
float colWidth;

color paper = color(244, 233, 210);
color film  = color(60, 45, 35);

void setup() {
  size(1000, 630);
  colWidth = width / 10.0;
  textFont(createFont("Georgia", 14));

  emotionColours = new color[9];
  emotionColours[0] = color(214, 96, 58);    
  emotionColours[1] = color(232, 178, 60);  
  emotionColours[2] = color(150, 170, 110);  
  emotionColours[3] = color(240, 140, 120);  
  emotionColours[4] = color(90, 130, 170);   
  emotionColours[5] = color(150, 70, 90);    
  emotionColours[6] = color(95, 95, 110);    
  emotionColours[7] = color(190, 150, 200); 
  emotionColours[8] = color(170, 160, 145);  

  // load my data (tab-separated because my notes have commas in them)
  table = loadTable("movies.tsv", "header, tsv");
  for (TableRow row : table.rows()) {
    Movie m = new Movie(
      row.getString("title"),
      row.getInt("year"),
      row.getFloat("rating"),
      row.getString("mainEmotion"),
      row.getString("memory"),
      row.getString("location"),
      row.getString("recommendTo"),
      row.getString("memoryNote")
    );
    movies.add(m);
  }

  arrange();
}

void draw() {
  background(paper);
  drawKey();
  drawStrips();

  hovered = null;
  for (Movie m : movies) {
    if (m.isHovered(mouseX, mouseY)) {
      hovered = m;
    }
  }

  for (Movie m : movies) {
    m.displayGlow();
  }
  for (Movie m : movies) {
    m.display(m == hovered);
  }

  drawInfoPanel();
}

void arrange() {
  for (int i = 0; i < movies.size() - 1; i++) {
    for (int j = 0; j < movies.size() - 1 - i; j++) {
      Movie a = movies.get(j);
      Movie b = movies.get(j + 1);
      boolean swap = false;
      if (sortByRating) {
        if (a.rating < b.rating) swap = true;   
      } else {
        if (a.year > b.year) swap = true;      
      }
      if (swap) {
        movies.set(j, b);
        movies.set(j + 1, a);
      }
    }
  }

  for (int i = 0; i < movies.size(); i++) {
    int col = i % 10;  
    int row = i / 10;  
    movies.get(i).x = colWidth * col + colWidth / 2 - 12;
    movies.get(i).y = topMargin + row * rowHeight + rowHeight / 2;
  }
}

void drawKey() {
  textSize(12);
  for (int i = 0; i < emotions.length; i++) {
    float lx = 25 + i * 107;
    float ly = 20;
    stroke(film);
    strokeWeight(1);
    fill(emotionColours[i]);
    ellipse(lx, ly, 14, 14);
    fill(film);
    textAlign(LEFT, CENTER);
    text(emotions[i], lx + 12, ly);
  }
}

void drawStrips() {
  noStroke();
  for (int r = 0; r < 10; r++) {
    float y = topMargin + r * rowHeight;
    fill(film);
    rect(0, y + 3, width, rowHeight - 6);
    fill(paper);
    for (float x = 6; x < width; x += 20) {
      rect(x, y + 5, 8, 4);
      rect(x, y + rowHeight - 9, 8, 4);
    }
  }
}

void drawInfoPanel() {
  float py = topMargin + 10 * rowHeight + 8;
  noStroke();
  fill(film);
  rect(20, py, width - 40, height - py - 10);

  fill(paper);
  textAlign(LEFT, TOP);
  if (hovered == null) {
    textSize(14);
    String order = "release year";
    if (sortByRating) {
      order = "my rating";
    }
    text("Sorted by " + order + ".   Hover over a reel to read my memory of it.   Press R = sort by rating, Y = sort by year.", 40, py + 20);
    text("Size = my rating   |   Colour = main emotion   |   Glowing reel = my all-time favourite", 40, py + 46);
  } else {
    textSize(16);
    text(hovered.title + " (" + hovered.year + ")   " + int(hovered.rating) + "/10", 40, py + 10);
    textSize(12);
    fill(hovered.emotionColour());
    text("Made me feel: " + hovered.emotion, 40, py + 36);
    fill(paper);
    text("Memory: " + hovered.memory + "   |   Watched in: " + hovered.location
         + "   |   I'd recommend it to: " + hovered.recommendTo, 200, py + 36);
    textSize(13);
    text(hovered.note, 40, py + 56, width - 80, 40);
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    sortByRating = true;
    arrange();
  }
  if (key == 'y' || key == 'Y') {
    sortByRating = false;
    arrange();
  }
}
