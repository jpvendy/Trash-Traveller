/*
  PROJECT TITLE: TRASH IT!
  SUBJECT: CCC100 - Fundamentals of Computer Applications

  GROUP MEMBERS:
  1. Publico, Janelle
  2. Ubagan, Yram Bel Newri

  DATE: December 17, 2026

  PURPOSE:
  Trash It! is a pixel-style sorting game that teaches players
  how to separate common waste into three categories:
  biodegradable, non-biodegradable, and recyclable.

  HOW TO PLAY:
  1. Click the title screen to view the instructions.
  2. Read the descriptions of the three waste categories.
  3. A random trash item will appear.
  4. Click the bin that matches the trash item's category.
  5. Earn 10 points for every correct answer.
  6. The game ends after 3 incorrect answers.
  7. Click the Game Over screen to return to the title screen.

  AI-USE STATEMENT:
  ChatGPT was used to assist with code revision, organization,
  and explanations of Processing functions. The group should
  review, test, and understand the code before submitting it.
*/

// ===== DATA (parallel arrays: same index = same item) =====

// names shown on screen (index 0-23)
String[] trashNames = {
  "BANANA PEEL", "APPLE CORE", "DRY LEAVES", "EGGSHELLS",
  "VEGETABLE SCRAPS", "FISH BONES", "LEFTOVER RICE", "FRUIT PEELS",
  "CANDY WRAPPER", "PLASTIC BAG", "STYROFOAM", "BROKEN CERAMIC",
  "USED SACHET", "DISPOSABLE DIAPER", "CIGARETTE BUTT", "RUBBER SLIPPERS",
  "PLASTIC BOTTLE", "TIN CAN", "NEWSPAPER", "CARDBOARD",
  "GLASS BOTTLE", "ALUMINUM CAN", "OLD NOTEBOOK", "PLASTIC CONTAINER"
};

// main correct category: 0 = bio, 1 = non-bio, 2 = recyclable
int[] trashTypes = {
  0, 0, 0, 0, 0, 0, 0, 0,
  1, 1, 1, 1, 1, 1, 1, 1,
  1, 1, 2, 2, 1, 1, 2, 1
};

// optional 2nd correct category (-1 = none)
int[] trashTypes2 = {
  -1, -1, -1, -1, -1, -1, -1, -1,
  2, -1, -1, -1, 2, -1, -1, -1,
  2, 2, 0, 0, 2, 2, 0, 2
};

// full category names (used in the wrong-answer message)
String[] typeLabels = {
  "BIODEGRADABLE",
  "NON-BIODEGRADABLE",
  "RECYCLABLE"
};

// short names (used when an item has two answers)
String[] typeShort = {
  "BIO", "NON-BIO", "RECYCLABLE"
};

// icon pieces: {color, x offset, y offset, width, height}
int[][][] icons = {
  {{#F0CD28,-30,0,60,15}, {#F0CD28,-21,15,45,12}, {#F0CD28,-9,27,24,12}, {#64411E,-30,0,9,9}},  
// 0 banana peel
  {{#DC5A32,-21,0,42,45}, {#F5D291,-15,12,30,21}, {#508232,0,-9,9,12}},  
// 1 apple core
  {{#328C37,-30,9,60,15}, {#328C37,-15,-6,30,45}, {#78B446,-6,0,9,30}},  
// 2 dry leaves
  {{#F5EBCD,-30,12,27,30}, {#F5EBCD,6,12,27,30}, {#DCCDAF,-21,21,12,9}, {#DCCDAF,12,21,12,9}},  
// 3 eggshells
  {{#419B41,-30,15,30,30}, {#419B41,3,9,27,36}, {#EB8737,-15,0,24,24}, {#F5C346,12,24,24,15}},  
// 4 vegetable scraps
  {{#EBEBDC,-30,24,57,9}, {#EBEBDC,-18,12,9,15}, {#EBEBDC,-6,9,9,18}, {#EBEBDC,6,9,9,18}, 
  {#EBEBDC,18,12,9,15}, {#EBEBDC,24,12,15,30}},  
// 5 fish bones
  {{#DCA564,-33,36,66,18}, {#FAF5E1,-27,15,54,21}, {#FAF5E1,-18,3,36,15}, {#FFFFFF,-12,9,9,6},
  {#FFFFFF,9,21,9,6}},  // 6 leftover rice
  {{#EB912D,-30,15,60,15}, {#EB912D,-18,3,36,15}, {#EB912D,-9,30,30,12}, {#FAC846,-15,18,27,9}},  
// 7 fruit peels
  {{#E64178,-27,9,54,36}, {#E64178,-39,0,12,54}, {#E64178,27,0,12,54}, {#F5DC3C,-9,18,18,15}},  
// 8 candy wrapper
  {{#DCE1EB,-30,15,60,45}, {#DCE1EB,-18,0,12,21}, {#DCE1EB,6,0,12,21}, {#AAC3D7,-15,30,30,6}},  
// 9 plastic bag
  {{#F5F5F5,-27,0,54,54}, {#F5F5F5,-18,54,36,9}, {#BEBEBE,-18,15,36,6}},  
// 10 styrofoam
  {{#96AFBE,-15,15,9,9}, {#96AFBE,15,24,9,9}},  
// 11 broken ceramic
  {{#F5B93C,-27,0,54,60}, {#E15041,-21,12,42,12}, {#FFFFFF,-15,33,30,6}},  
// 12 used sachet
  {{#EBEBDC,-30,9,60,39}, {#EBEBDC,-21,0,42,51}, {#73BEDC,-9,12,18,27}, {#C8C8C8,-36,15,9,21}, {#C8C8C8,27,15,9,21}},  
// 13 disposable diaper
  {{#F5EBD2,-30,18,57,15}, {#BE7346,12,18,15,15}, {#7D7D7D,-30,18,9,15}},  
// 14 cigarette butt
  {{#4673BE,-30,6,27,57}, {#4673BE,6,6,27,57}, {#F5C35A,-21,15,9,24}, {#F5C35A,15,15,9,24}},  
// 15 rubber slippers
  {{#5ABEE6,-18,9,36,51}, {#5ABEE6,-9,0,18,12}, {#DCDCDC,-12,24,24,9}, {#3282B9,-9,-6,18,9}},  
// 16 plastic bottle
  {{#AAAAAA,-27,6,54,51}, {#DCDCDC,-24,0,48,9}, {#DCDCDC,-24,54,48,9}, {#646464,-6,15,12,24}},  
// 17 tin can
  {{#EBE1C3,-36,0,72,60}, {#5A554B,-27,9,54,9}, {#5A554B,-27,27,21,6}, {#5A554B,3,27,24,6}, {#5A554B,-27,42,54,6}},  
// 18 newspaper
  {{#A56937,-36,6,72,51}, {#CD965A,-27,15,54,33}, {#7D502D,-21,24,42,6}},  // 19 cardboard
  {{#5AAF7D,-18,15,36,45}, {#5AAF7D,-9,0,18,21}, {#AFE1BE,-9,24,9,24}, {#417D55,-9,-6,18,9}},  
// 20 glass bottle
  {{#BEC8D2,-24,6,48,54}, {#E6E6E6,-21,0,42,9}, {#E6E6E6,-21,54,42,9}, {#469BCD,-18,21,36,15}, {#F5F5F5,-6,9,12,6}},  
// 21 aluminum can
  {{#DC6455,-30,0,60,66}, {#F5E6C3,-21,9,42,48}, {#646982,-27,9,6,48}, {#7891B4,-15,21,30,6}, {#7891B4,-15,36,30,6}},  
// 22 old notebook
  {{#5AAFDC,-33,15,66,45}, {#A0D7F0,-27,6,54,15}, {#3C82BE,-24,33,48,9}, {#E1E1E1,-15,45,30,6}}  
// 23 plastic container
};

// screens: 0 title, 1 instructions, 2 game, 3 game over
int screen = 0, item, score = 0, highestScore = 0, mistakes = 0, correct = 0;
String feedback = "";
boolean feedbackGood;

void setup() {
  size(480, 750);
  noSmooth();
  noStroke();
  textFont(createFont("Monospaced", 48));
  resetGame();
}

void draw() {
  drawEnvironment();
  textAlign(CENTER);
  if (screen == 0) drawTitle();
  else if (screen == 1) drawInstructions();
  else if (screen == 2) drawGame();
  else drawGameOver();
}

// ===== HELPERS =====
void block(int c, int x, int y, int w, int h) {
  fill(c);
  rect(x, y, w, h);
}

void label(String s, int x, int y, int size, int c) {
  fill(c);
  textSize(size);
  text(s, x, y);
}

// ===== SCREENS =====
void drawTitle() {
  label("TRASH", 243, 225, 48, #233737);    // shadow
  label("IT!", 243, 285, 48, #233737);
  label("TRASH", 240, 222, 48, #FFDC5F);
  label("IT!", 240, 282, 48, #FFDC5F);
  drawTrash(16, 165, 375);
  drawTrash(17, 315, 375);
  drawTrash(18, 240, 390);
  label("A PIXEL SORTING ADVENTURE", 240, 498, 15, #FFFFFF);
  label("CLICK TO START", 240, 615, 21, #FFDC5F);
}

void drawInstructions() {
  block(#2D3737, 18, 21, 444, 711);
  block(#FFEEBE, 24, 27, 432, 699);
  label("HOW TO SORT TRASH", 240, 81, 27, #5A412D);

  int[] colors = {#4BAF55, #E67D41, #419BDC};
  String[] notes = {"BREAKS DOWN NATURALLY", "DOES NOT BREAK DOWN EASILY", "CAN BE PROCESSED AGAIN"};
  for (int i = 0; i < 3; i++) {
    block(colors[i], 36, 120 + i * 105, 408, 87);
    label(typeLabels[i], 240, 153 + i * 105, 18, #FFFFFF);
    label(notes[i], 240, 186 + i * 105, 15, #FFFFFF);
  }

  label("HOW TO PLAY", 240, 468, 18, #5A412D);
  String[] rules = {"1. A RANDOM TRASH ITEM WILL POP UP.", "2. IDENTIFY ITS CORRECT CATEGORY.",
    "3. CLICK ONE OF THE THREE BINS.", "4. EARN 10 POINTS PER RIGHT ANSWER.",
    "5. GET 3 WRONG ANSWERS = GAME OVER."};
  for (int i = 0; i < 5; i++) label(rules[i], 240, 507 + i * 30, 15, #5A412D);
  label("CLICK TO PLAY!", 240, 696, 18, #4B7841);
}

void drawGame() {
  // top bar
  block(#233737, 0, 0, 480, 108);
  block(#2D5555, 3, 3, 474, 102);
  textAlign(LEFT);
  label("TRASH IT!", 15, 39, 21, #FFE682);
  label("SCORE: " + score, 15, 75, 15, #FFFFFF);
  textAlign(CENTER);
  label("HIGHEST SCORE: " + highestScore, 240, 75, 15, #FFDC5F);
  textAlign(RIGHT);
  label("WRONG: " + mistakes + "/3", 465, 75, 15, #FFA08C);
  textAlign(CENTER);

  // question box
  block(#2D3737, 39, 144, 402, 309);
  block(#FFEEBE, 45, 150, 390, 297);
  label("WHAT IS THIS TRASH?", 240, 192, 21, #5A412D);
  drawTrash(item, 240, 273);
  label(trashNames[item], 240, 372, 18, #5A412D);
  if (feedback.equals("")) label("CHOOSE THE CORRECT CATEGORY!", 240, 417, 15, #6E5F4B);
  else label(feedback, 240, 417, 15, feedbackGood ? #28873C : #D24141);

  label("CLASSIFY THE TRASH!", 240, 531, 15, #FFE682);
  for (int i = 0; i < 3; i++) drawBin(15 + i * 156, 555, i);
  label("CORRECT ANSWERS: " + correct, 240, 732, 15, #FFFFFF);
}

void drawGameOver() {
  block(#283741, 36, 165, 408, 435);
  block(#FFEEBE, 42, 171, 396, 423);
  label("GAME OVER!", 240, 255, 39, #DC4B41);
  label("TOO MANY WRONG ANSWERS!", 240, 324, 18, #644132);
  label("FINAL SCORE: " + score, 240, 384, 18, #644132);
  label("HIGHEST SCORE: " + highestScore, 240, 435, 18, #644132);
  label("CORRECT SORTS: " + correct, 240, 474, 18, #644132);
  block(#4B9655, 96, 525, 288, 45);
  label("PLAY AGAIN", 240, 555, 18, #FFFFFF);
  label("CLICK TO RETURN TO TITLE", 240, 648, 15, #5A412D);
}

// ===== BACKGROUND =====
void drawEnvironment() {
  background(#73C3EB);
  block(#FFDC64, 375, 60, 45, 45);            // sun
  rect(387, 48, 21, 69);
  rect(363, 72, 69, 21);
  drawCloud(60, 90);
  drawCloud(255, 54);
  fill(#69AF6E);                            // hills
  ellipse(45, 375, 300, 195);
  ellipse(300, 360, 360, 225);
  ellipse(495, 390, 300, 195);
  block(#50A555, 0, 345, 480, 405);           // grass
  block(#3C8C4B, 0, 435, 480, 315);

  int[][] flowers = {{30, 570}, {96, 675}, {435, 660}, {360, 540}, {135, 390}, {345, 435}};
  for (int[] f : flowers) drawFlower(f[0], f[1]);

  fill(#78C35A);                            // grass blades
  for (int i = 0; i < 55; i++) rect((i * 111) % 480, 375 + (i * 69) % 360, 6, 6);
  fill(#2D7D41);
  for (int i = 0; i < 35; i++) rect((i * 87) % 480, 390 + (i * 93) % 345, 6, 9);
}

void drawCloud(int x, int y) {
  block(#FFFFFF, x, y, 51, 18);
  rect(x + 12, y - 12, 24, 15);
  rect(x + 39, y + 6, 21, 12);
  block(#E1F0F5, x + 9, y + 15, 42, 6);
}

void drawFlower(int x, int y) {
  block(#2D6937, x + 9, y + 15, 6, 24);       // stem
  block(#FFDC64, x, y + 3, 12, 12);           // petals
  rect(x + 15, y + 3, 12, 12);
  rect(x + 9, y - 6, 12, 12);
  rect(x + 9, y + 12, 12, 12);
  block(#EB7364, x + 9, y + 6, 9, 9);         // center
}

// ===== TRASH AND BINS =====
void drawTrash(int n, int x, int y) {
  if (n == 11) {                            // broken ceramic uses slanted shapes
    fill(#E1DCCD);
    quad(x - 30, y + 15, x - 9, y, x + 3, y + 30, x - 21, y + 45);
    quad(x + 6, y + 15, x + 27, y + 6, x + 33, y + 39, x + 12, y + 51);
  }
  for (int[] p : icons[n]) block(p[0], x + p[1], y + p[2], p[3], p[4]);
}

void drawBin(int x, int y, int type) {
  int[] colors = {#4BB455, #EB7D41, #419BE1};
  block(#28373C, x, y, 138, 156);
  block(colors[type], x + 6, y + 6, 126, 144);
  fill(255, 75);                            // shine
  rect(x + 9, y + 9, 120, 12);
  if (type == 2) {
    label("RECYCLABLE", x + 69, y + 51, 15, #FFFFFF);
  } else {
    label(typeShort[type], x + 69, y + 39, 15, #FFFFFF);
    label("DEGRADABLE", x + 69, y + 63, 15, #FFFFFF);
  }
  block(#284146, x + 39, y + 87, 60, 42);
  block(#F5F5F5, x + 45, y + 93, 48, 30);
  block(colors[type], x + 51, y + 99, 36, 18);
}

// ===== LOGIC =====
void resetGame() {                          // highestScore stays
  score = mistakes = correct = 0;
  feedback = "";
  item = int(random(trashNames.length));
}

void mousePressed() {
  if (screen == 0) {
    screen = 1;
  } else if (screen == 1) {
    resetGame();
    screen = 2;
  } else if (screen == 2) {
    for (int i = 0; i < 3; i++) {
      int x = 15 + i * 156;
      if (mouseX >= x && mouseX < x + 138 && mouseY >= 555 && mouseY < 711) checkAnswer(i);
    }
  } else {
    screen = 0;
  }
}

void checkAnswer(int bin) {
  int a = trashTypes[item], b = trashTypes2[item];
  feedbackGood = bin == a || bin == b;
  if (feedbackGood) {
    score += 10;
    correct++;
    highestScore = max(score, highestScore);
    feedback = "CORRECT! +10 POINTS";
  } else {
    mistakes++;
    feedback = "WRONG! IT IS " + (b == -1 ? typeLabels[a] : typeShort[a] + " / " + typeShort[b]);
  }
  if (mistakes >= 3) screen = 3;
  else item = int(random(trashNames.length));
}
