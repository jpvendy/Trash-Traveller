
/*
  PROJECT TITLE: TRASH TRAVELLER
  SUBJECT: CCC100 - Fundamentals of Computer Applications

  GROUP MEMBERS:
  1. [Member 1]
  2. [Member 2]
  3. [Member 3]

  DATE: December 17, 2026

  PURPOSE:
  Trash Traveller is a pixel-style sorting game that teaches players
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


// ========================================
// 1. ARRAYS AND VARIABLES
// ========================================

// Names of all possible trash items
String[] trashNames = {

  // BIODEGRADABLE
  "BANANA PEEL",
  "APPLE CORE",
  "DRY LEAVES",
  "EGGSHELLS",
  "VEGETABLE SCRAPS",
  "FISH BONES",
  "LEFTOVER RICE",
  "FRUIT PEELS",

  // NON-BIODEGRADABLE
  "CANDY WRAPPER",
  "PLASTIC BAG",
  "STYROFOAM",
  "BROKEN CERAMIC",
  "USED SACHET",
  "DISPOSABLE DIAPER",
  "CIGARETTE BUTT",
  "RUBBER SLIPPERS",

  // RECYCLABLE
  "PLASTIC BOTTLE",
  "TIN CAN",
  "NEWSPAPER",
  "CARDBOARD",
  "GLASS BOTTLE",
  "ALUMINUM CAN",
  "OLD NOTEBOOK",
  "PLASTIC CONTAINER"
};


// Category numbers:
// 0 = Biodegradable
// 1 = Non-biodegradable
// 2 = Recyclable

int[] trashTypes = {

  // BIODEGRADABLE
  0, 0, 0, 0, 0, 0, 0, 0,

  // NON-BIODEGRADABLE
  1, 1, 1, 1, 1, 1, 1, 1,

  // RECYCLABLE
  2, 2, 2, 2, 2, 2, 2, 2
};


// Screen numbers
final int TITLE = 0;
final int INSTRUCTIONS = 1;
final int GAME = 2;
final int GAME_OVER = 3;


// Game variables
int screen = TITLE;
int currentTrash = 0;

int score = 0;
int mistakes = 0;
int correct = 0;


// ========================================
// 2. SETUP
// ========================================

void setup() {

  size(480, 750);

  noSmooth();

  textFont(createFont("Monospaced", 18));

  newTrash();
}


// ========================================
// 3. MAIN DRAW FUNCTION
// ========================================

void draw() {

  scale(3);

  if (screen == TITLE) {
    drawTitleScreen();
  }

  else if (screen == INSTRUCTIONS) {
    drawInstructionsScreen();
  }

  else if (screen == GAME) {
    drawGameScreen();
  }

  else if (screen == GAME_OVER) {
    drawGameOverScreen();
  }
}


// ========================================
// 4. TITLE SCREEN
// ========================================

void drawTitleScreen() {

  drawEnvironment();

  fill(35, 55, 55);
  textAlign(CENTER);
  textSize(16);

  text("TRASH", 81, 66);
  text("TRAVELLER", 81, 86);

  fill(255, 220, 95);

  text("TRASH", 80, 65);
  text("TRAVELLER", 80, 85);

  drawTraveller(80, 115);

  fill(255);
  textSize(5);

  text("A PIXEL CLEAN-UP ADVENTURE", 80, 168);

  fill(255, 220, 95);
  textSize(7);

  text("CLICK TO START", 80, 205);
}


// ========================================
// 5. INSTRUCTIONS SCREEN
// ========================================

void drawInstructionsScreen() {

  drawEnvironment();

  fill(45, 55, 55);
  rect(6, 7, 148, 237);

  fill(255, 238, 190);
  rect(8, 9, 144, 233);

  fill(90, 65, 45);
  textAlign(CENTER);
  textSize(9);

  text("HOW TO SORT TRASH", 80, 27);

  fill(75, 175, 85);
  rect(12, 40, 136, 29);

  fill(255);
  textSize(6);

  text("BIODEGRADABLE", 80, 51);

  textSize(5);
  text("BREAKS DOWN NATURALLY", 80, 62);

  fill(230, 125, 65);
  rect(12, 75, 136, 29);

  fill(255);
  textSize(6);

  text("NON-BIODEGRADABLE", 80, 86);

  textSize(5);
  text("DOES NOT BREAK DOWN EASILY", 80, 97);

  fill(65, 155, 220);
  rect(12, 110, 136, 29);

  fill(255);
  textSize(6);

  text("RECYCLABLE", 80, 121);

  textSize(5);
  text("CAN BE PROCESSED AGAIN", 80, 132);

  fill(90, 65, 45);
  textSize(6);

  text("HOW TO PLAY", 80, 163);

  textSize(5);

  text("1. LOOK AT THE RANDOM TRASH ITEM.", 80, 178);
  text("2. CLICK THE CORRECT BIN.", 80, 190);
  text("3. EARN 10 POINTS PER CORRECT SORT.", 80, 202);

  fill(210, 65, 65);
  text("3 WRONG ANSWERS = GAME OVER!", 80, 219);

  fill(75, 120, 65);
  textSize(6);

  text("CLICK TO PLAY!", 80, 237);
}


// ========================================
// 6. GAME SCREEN
// ========================================

void drawGameScreen() {

  drawEnvironment();

  drawHUD();

  drawTraveller(80, 150);

  fill(45, 55, 55);
  rect(24, 34, 112, 96);

  fill(255, 238, 190);
  rect(26, 36, 108, 92);

  fill(90, 65, 45);
  textAlign(CENTER);
  textSize(6);

  text("SORT THIS TRASH!", 80, 48);

  drawTrash(currentTrash, 80, 83);

  fill(90, 65, 45);
  textSize(5);

  text(trashNames[currentTrash], 80, 116);

  drawBin(5, 195, 0);
  drawBin(57, 195, 1);
  drawBin(109, 195, 2);

  fill(255);
  textSize(5);

  text("CLICK THE CORRECT BIN!", 80, 188);

  fill(255, 230, 130);
  text("SORTED: " + correct, 80, 245);
}


// ========================================
// 7. HEADS-UP DISPLAY
// ========================================

void drawHUD() {

  fill(35, 55, 55);
  rect(0, 0, 160, 29);

  fill(45, 85, 85);
  rect(1, 1, 158, 27);

  fill(255, 230, 130);
  textAlign(LEFT);
  textSize(6);

  text("SCORE: " + score, 6, 11);

  fill(255, 160, 140);
  text("WRONG: " + mistakes + "/3", 6, 22);

  fill(255, 220, 95);
  rect(145, 7, 5, 5);
  rect(153, 15, 3, 3);
}


// ========================================
// 8. GAME OVER SCREEN
// ========================================

void drawGameOverScreen() {

  drawEnvironment();

  fill(40, 55, 65);
  rect(12, 55, 136, 145);

  fill(255, 238, 190);
  rect(14, 57, 132, 141);

  fill(220, 75, 65);
  textAlign(CENTER);
  textSize(13);

  text("GAME OVER!", 80, 85);

  fill(100, 65, 50);
  textSize(6);

  text("TOO MANY WRONG SORTS!", 80, 108);
  text("FINAL SCORE: " + score, 80, 132);
  text("TRASH SORTED: " + correct, 80, 150);

  fill(75, 150, 85);
  rect(32, 175, 96, 15);

  fill(255);
  textSize(6);

  text("PLAY AGAIN", 80, 185);
}


// ========================================
// 9. BACKGROUND ENVIRONMENT
// ========================================

void drawEnvironment() {

  background(115, 195, 235);

  fill(255, 220, 100);
  rect(125, 20, 15, 15);
  rect(129, 16, 7, 23);
  rect(121, 24, 23, 7);

  drawCloud(20, 30);
  drawCloud(85, 18);

  fill(105, 175, 110);
  ellipse(15, 125, 100, 65);
  ellipse(100, 120, 120, 75);
  ellipse(165, 130, 100, 65);

  fill(80, 165, 85);
  rect(0, 115, 160, 135);

  fill(60, 140, 75);
  rect(0, 145, 160, 105);

  fill(190, 135, 80);
  quad(50, 250, 105, 250, 93, 155, 70, 155);

  fill(210, 160, 100);
  quad(55, 250, 91, 250, 85, 155, 76, 155);

  fill(155, 105, 65);
  rect(65, 210, 5, 3);
  rect(82, 185, 4, 3);
  rect(76, 230, 5, 3);

  drawTree(13, 95);
  drawTree(140, 100);
  drawTree(25, 165);
  drawTree(137, 165);

  drawFlower(10, 190);
  drawFlower(32, 225);
  drawFlower(145, 220);
  drawFlower(120, 180);
  drawFlower(45, 130);
  drawFlower(115, 145);

  drawGrass();
}


// ========================================
// 10. CLOUD FUNCTION
// ========================================

void drawCloud(int x, int y) {

  noStroke();

  fill(255);
  rect(x, y, 17, 6);
  rect(x + 4, y - 4, 8, 5);
  rect(x + 13, y + 2, 7, 4);

  fill(225, 240, 245);
  rect(x + 3, y + 5, 14, 2);
}


// ========================================
// 11. TREE FUNCTION
// ========================================

void drawTree(int x, int y) {

  noStroke();

  fill(115, 75, 45);
  rect(x + 8, y + 17, 7, 19);

  fill(40, 115, 65);
  rect(x + 2, y + 9, 20, 13);
  rect(x + 6, y + 3, 13, 15);
  rect(x, y + 13, 7, 9);
  rect(x + 18, y + 13, 8, 9);

  fill(80, 175, 80);
  rect(x + 6, y + 7, 7, 5);
  rect(x + 15, y + 13, 5, 4);
}


// ========================================
// 12. FLOWER FUNCTION
// ========================================

void drawFlower(int x, int y) {

  noStroke();

  fill(45, 105, 55);
  rect(x + 3, y + 5, 2, 8);

  fill(255, 220, 100);
  rect(x, y + 1, 4, 4);
  rect(x + 5, y + 1, 4, 4);
  rect(x + 3, y - 2, 4, 4);
  rect(x + 3, y + 4, 4, 4);

  fill(235, 115, 100);
  rect(x + 3, y + 2, 3, 3);
}


// ========================================
// 13. GRASS FUNCTION
// ========================================

void drawGrass() {

  noStroke();

  fill(120, 195, 90);

  for (int i = 0; i < 55; i++) {

    int grassX = (i * 37) % 160;
    int grassY = 125 + (i * 23) % 120;

    rect(grassX, grassY, 2, 2);
  }

  fill(45, 125, 65);

  for (int i = 0; i < 35; i++) {

    int grassX = (i * 29) % 160;
    int grassY = 130 + (i * 31) % 115;

    rect(grassX, grassY, 2, 3);
  }
}


// ========================================
// 14. RANDOM TRASH FUNCTION
// ========================================

void newTrash() {

  currentTrash = int(random(trashNames.length));
}


// ========================================
// 15. DRAW TRASH FUNCTION
// ========================================

void drawTrash(int item, int x, int y) {

  noStroke();

  // 0: BANANA PEEL
  if (item == 0) {

    fill(240, 205, 40);
    rect(x - 10, y, 20, 5);
    rect(x - 7, y + 5, 15, 4);
    rect(x - 3, y + 9, 8, 4);

    fill(100, 65, 30);
    rect(x - 10, y, 3, 3);
  }

  // 1: APPLE CORE
  else if (item == 1) {

    fill(220, 90, 50);
    rect(x - 7, y, 14, 15);

    fill(245, 210, 145);
    rect(x - 5, y + 4, 10, 7);

    fill(80, 130, 50);
    rect(x, y - 3, 3, 4);
  }

  // 2: DRY LEAVES
  else if (item == 2) {

    fill(50, 140, 55);
    rect(x - 10, y + 3, 20, 5);
    rect(x - 5, y - 2, 10, 15);

    fill(120, 180, 70);
    rect(x - 2, y, 3, 10);
  }

  // 3: EGGSHELLS
  else if (item == 3) {

    fill(245, 235, 205);
    rect(x - 10, y + 4, 9, 10);
    rect(x + 2, y + 4, 9, 10);

    fill(220, 205, 175);
    rect(x - 7, y + 7, 4, 3);
    rect(x + 4, y + 7, 4, 3);
  }

  // 4: VEGETABLE SCRAPS
  else if (item == 4) {

    fill(65, 155, 65);
    rect(x - 10, y + 5, 10, 10);
    rect(x + 1, y + 3, 9, 12);

    fill(235, 135, 55);
    rect(x - 5, y, 8, 8);

    fill(245, 195, 70);
    rect(x + 4, y + 8, 8, 5);
  }

  // 5: FISH BONES
  else if (item == 5) {

    fill(235, 235, 220);
    rect(x - 10, y + 8, 19, 3);

    fill(215, 215, 200);
    rect(x - 6, y + 4, 3, 5);
    rect(x - 2, y + 3, 3, 6);
    rect(x + 2, y + 3, 3, 6);
    rect(x + 6, y + 4, 3, 5);

    rect(x + 8, y + 4, 5, 10);
  }

  // 6: LEFTOVER RICE
  else if (item == 6) {

    fill(220, 165, 100);
    rect(x - 11, y + 12, 22, 6);

    fill(250, 245, 225);
    rect(x - 9, y + 5, 18, 7);
    rect(x - 6, y + 1, 12, 5);

    fill(255);
    rect(x - 4, y + 3, 3, 2);
    rect(x + 3, y + 7, 3, 2);
  }

  // 7: FRUIT PEELS
  else if (item == 7) {

    fill(235, 145, 45);
    rect(x - 10, y + 5, 20, 5);
    rect(x - 6, y + 1, 12, 5);
    rect(x - 3, y + 10, 10, 4);

    fill(250, 200, 70);
    rect(x - 5, y + 6, 9, 3);
  }

  // 8: CANDY WRAPPER
  else if (item == 8) {

    fill(230, 65, 120);
    rect(x - 9, y + 3, 18, 12);
    rect(x - 13, y, 4, 18);
    rect(x + 9, y, 4, 18);

    fill(245, 220, 60);
    rect(x - 3, y + 6, 6, 5);
  }

  // 9: PLASTIC BAG
  else if (item == 9) {

    fill(220, 225, 235);
    rect(x - 10, y + 5, 20, 15);
    rect(x - 6, y, 4, 7);
    rect(x + 2, y, 4, 7);

    fill(170, 195, 215);
    rect(x - 5, y + 10, 10, 2);
  }

  // 10: STYROFOAM
  else if (item == 10) {

    fill(245);
    rect(x - 9, y, 18, 18);
    rect(x - 6, y + 18, 12, 3);

    fill(190);
    rect(x - 6, y + 5, 12, 2);
  }

  // 11: BROKEN CERAMIC
  else if (item == 11) {

    fill(225, 220, 205);
    quad(x - 10, y + 5, x - 3, y, x + 1, y + 10, x - 7, y + 15);
    quad(x + 2, y + 5, x + 9, y + 2, x + 11, y + 13, x + 4, y + 17);

    fill(150, 175, 190);
    rect(x - 5, y + 5, 3, 3);
    rect(x + 5, y + 8, 3, 3);
  }

  // 12: USED SACHET
  else if (item == 12) {

    fill(245, 185, 60);
    rect(x - 9, y, 18, 20);

    fill(225, 80, 65);
    rect(x - 7, y + 4, 14, 4);

    fill(255);
    rect(x - 5, y + 11, 10, 2);
  }

  // 13: DISPOSABLE DIAPER
  else if (item == 13) {

    fill(235, 235, 220);
    rect(x - 10, y + 3, 20, 13);
    rect(x - 7, y, 14, 17);

    fill(115, 190, 220);
    rect(x - 3, y + 4, 6, 9);

    fill(200);
    rect(x - 12, y + 5, 3, 7);
    rect(x + 9, y + 5, 3, 7);
  }

  // 14: CIGARETTE BUTT
  else if (item == 14) {

    fill(245, 235, 210);
    rect(x - 10, y + 6, 19, 5);

    fill(190, 115, 70);
    rect(x + 4, y + 6, 5, 5);

    fill(125);
    rect(x - 10, y + 6, 3, 5);
  }

  // 15: RUBBER SLIPPERS
  else if (item == 15) {

    fill(70, 115, 190);
    rect(x - 10, y + 2, 9, 19);
    rect(x + 2, y + 2, 9, 19);

    fill(245, 195, 90);
    rect(x - 7, y + 5, 3, 8);
    rect(x + 5, y + 5, 3, 8);
  }

  // 16: PLASTIC BOTTLE
  else if (item == 16) {

    fill(90, 190, 230);
    rect(x - 6, y + 3, 12, 17);
    rect(x - 3, y, 6, 4);

    fill(220);
    rect(x - 4, y + 8, 8, 3);

    fill(50, 130, 185);
    rect(x - 3, y - 2, 6, 3);
  }

  // 17: TIN CAN
  else if (item == 17) {

    fill(170);
    rect(x - 9, y + 2, 18, 17);

    fill(220);
    rect(x - 8, y, 16, 3);
    rect(x - 8, y + 18, 16, 3);

    fill(100);
    rect(x - 2, y + 5, 4, 8);
  }

  // 18: NEWSPAPER
  else if (item == 18) {

    fill(235, 225, 195);
    rect(x - 12, y, 24, 20);

    fill(90, 85, 75);
    rect(x - 9, y + 3, 18, 3);
    rect(x - 9, y + 9, 7, 2);
    rect(x + 1, y + 9, 8, 2);
    rect(x - 9, y + 14, 18, 2);
  }

  // 19: CARDBOARD
  else if (item == 19) {

    fill(165, 105, 55);
    rect(x - 12, y + 2, 24, 17);

    fill(205, 150, 90);
    rect(x - 9, y + 5, 18, 11);

    fill(125, 80, 45);
    rect(x - 7, y + 8, 14, 2);
  }

  // 20: GLASS BOTTLE
  else if (item == 20) {

    fill(90, 175, 125);
    rect(x - 6, y + 5, 12, 15);
    rect(x - 3, y, 6, 7);

    fill(175, 225, 190);
    rect(x - 3, y + 8, 3, 8);

    fill(65, 125, 85);
    rect(x - 3, y - 2, 6, 3);
  }

  // 21: ALUMINUM CAN
  else if (item == 21) {

    fill(190, 200, 210);
    rect(x - 8, y + 2, 16, 18);

    fill(230);
    rect(x - 7, y, 14, 3);
    rect(x - 7, y + 18, 14, 3);

    fill(70, 155, 205);
    rect(x - 6, y + 7, 12, 5);

    fill(245);
    rect(x - 2, y + 3, 4, 2);
  }

  // 22: OLD NOTEBOOK
  else if (item == 22) {

    fill(220, 100, 85);
    rect(x - 10, y, 20, 22);

    fill(245, 230, 195);
    rect(x - 7, y + 3, 14, 16);

    fill(100, 105, 130);
    rect(x - 9, y + 3, 2, 16);

    fill(120, 145, 180);
    rect(x - 5, y + 7, 10, 2);
    rect(x - 5, y + 12, 10, 2);
  }

  // 23: PLASTIC CONTAINER
  else if (item == 23) {

    fill(90, 175, 220);
    rect(x - 11, y + 5, 22, 15);

    fill(160, 215, 240);
    rect(x - 9, y + 2, 18, 5);

    fill(60, 130, 190);
    rect(x - 8, y + 11, 16, 3);

    fill(225);
    rect(x - 5, y + 15, 10, 2);
  }
}


// ========================================
// 16. DRAW TRAVELLER FUNCTION
// ========================================

void drawTraveller(int x, int y) {

  noStroke();

  // Character shadow
  fill(45, 100, 55);
  rect(x - 13, y + 35, 27, 4);

  // Backpack
  fill(115, 65, 35);
  rect(x - 14, y + 12, 8, 17);

  fill(175, 105, 50);
  rect(x - 13, y + 14, 6, 11);

  // Backpack strap
  fill(85, 50, 30);
  rect(x - 8, y + 12, 3, 13);

  // Legs
  fill(55, 65, 100);
  rect(x - 7, y + 27, 6, 9);
  rect(x + 2, y + 27, 6, 9);

  // Boots
  fill(90, 55, 35);
  rect(x - 9, y + 34, 8, 4);
  rect(x + 1, y + 34, 9, 4);

  // Body
  fill(45, 145, 100);
  rect(x - 9, y + 13, 18, 15);

  // Shirt details
  fill(255, 190, 75);
  rect(x - 3, y + 15, 6, 8);

  // Arms
  fill(225, 165, 115);
  rect(x - 12, y + 16, 4, 11);
  rect(x + 8, y + 16, 4, 11);

  // Hands
  fill(240, 190, 140);
  rect(x - 12, y + 26, 4, 4);
  rect(x + 8, y + 26, 4, 4);

  // Neck
  fill(225, 165, 115);
  rect(x - 3, y + 10, 6, 5);

  // Face
  fill(240, 185, 135);
  rect(x - 8, y + 1, 16, 12);

  // Hair
  fill(85, 45, 30);
  rect(x - 9, y - 3, 18, 6);
  rect(x - 10, y, 4, 9);
  rect(x + 6, y, 4, 5);

  // Hair highlight
  fill(125, 70, 40);
  rect(x - 5, y - 2, 6, 2);

  // Eyes
  fill(40, 40, 45);
  rect(x - 5, y + 6, 2, 3);
  rect(x + 3, y + 6, 2, 3);

  // Small smile
  fill(160, 75, 65);
  rect(x - 1, y + 10, 3, 1);

  // Adventurer scarf
  fill(235, 100, 65);
  rect(x - 5, y + 12, 10, 3);
  rect(x + 4, y + 14, 3, 6);
}


// ========================================
// 17. DRAW SORTING BINS FUNCTION
// ========================================

void drawBin(int x, int y, int type) {

  color binColor;

  if (type == 0) {
    binColor = color(75, 180, 85);
  }

  else if (type == 1) {
    binColor = color(235, 125, 65);
  }

  else {
    binColor = color(65, 155, 225);
  }

  fill(40, 55, 60);
  rect(x, y, 46, 48);

  fill(binColor);
  rect(x + 2, y + 2, 42, 44);

  fill(255, 255, 255, 75);
  rect(x + 3, y + 3, 40, 4);

  fill(255);
  textAlign(CENTER);
  textSize(5);

  if (type == 0) {

    text("BIO", x + 23, y + 12);
    text("DEGRADABLE", x + 23, y + 20);
  }

  else if (type == 1) {

    text("NON-BIO", x + 23, y + 12);
    text("DEGRADABLE", x + 23, y + 20);
  }

  else {

    text("RECYCLABLE", x + 23, y + 16);
  }

  fill(40, 65, 70);
  rect(x + 13, y + 27, 20, 14);

  fill(245);
  rect(x + 15, y + 29, 16, 10);

  fill(binColor);
  rect(x + 17, y + 31, 12, 6);
}


// ========================================
// 18. CHECK PLAYER'S BIN CLICK
// ========================================

void checkBinClick(int mx, int my) {

  if (my < 195 || my >= 243) {
    return;
  }

  int chosenBin = -1;

  if (mx >= 5 && mx < 51) {
    chosenBin = 0;
  }

  else if (mx >= 57 && mx < 103) {
    chosenBin = 1;
  }

  else if (mx >= 109 && mx < 155) {
    chosenBin = 2;
  }

  if (chosenBin == -1) {
    return;
  }

  if (chosenBin == trashTypes[currentTrash]) {

    score += 10;
    correct++;
  }

  else {

    mistakes++;
  }

  if (mistakes >= 3) {

    screen = GAME_OVER;
  }

  else {

    newTrash();
  }
}


// ========================================
// 19. MOUSE CONTROLS
// ========================================

void mousePressed() {

  int mx = mouseX / 3;
  int my = mouseY / 3;

  if (screen == TITLE) {

    screen = INSTRUCTIONS;
  }

  else if (screen == INSTRUCTIONS) {

    score = 0;
    mistakes = 0;
    correct = 0;

    newTrash();

    screen = GAME;
  }

  else if (screen == GAME) {

    checkBinClick(mx, my);
  }

  else if (screen == GAME_OVER) {

    score = 0;
    mistakes = 0;
    correct = 0;

    newTrash();

    screen = TITLE;
  }
}
