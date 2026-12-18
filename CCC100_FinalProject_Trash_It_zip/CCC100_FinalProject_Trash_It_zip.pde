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

String[] trashNames = {
  "BANANA PEEL", "APPLE CORE", "DRY LEAVES", "EGGSHELLS",
  "VEGETABLE SCRAPS", "FISH BONES", "LEFTOVER RICE", "FRUIT PEELS",
  "CANDY WRAPPER", "PLASTIC BAG", "STYROFOAM", "BROKEN CERAMIC",
  "USED SACHET", "DISPOSABLE DIAPER", "CIGARETTE BUTT", "RUBBER SLIPPERS",
  "PLASTIC BOTTLE", "TIN CAN", "NEWSPAPER", "CARDBOARD",
  "GLASS BOTTLE", "ALUMINUM CAN", "OLD NOTEBOOK", "PLASTIC CONTAINER"
};

int[] trashTypes = {
  0, 0, 0, 0, 0, 0, 0, 0,
  1, 1, 1, 1, 1, 1, 1, 1,
  1, 1, 2, 2, 1, 1, 2, 1
};

int[] trashTypes2 = {
  -1, -1, -1, -1, -1, -1, -1, -1,
  2, -1, -1, -1, 2, -1, -1, -1,
  2, 2, 0, 0, 2, 2, 0, 2
};

String[] typeLabels = {
  "BIODEGRADABLE",
  "NON-BIODEGRADABLE",
  "RECYCLABLE"
};

String[] typeShort = {
  "BIO", "NON-BIO", "RECYCLABLE"
};

final int TITLE = 0;
final int INSTRUCTIONS = 1;
final int GAME = 2;
final int GAME_OVER = 3;

int screen = TITLE;

int currentTrash = 0;
int score = 0;
int highestScore = 0;
int mistakes = 0;
int correct = 0;

String feedback = "";
int feedbackTimer = 0;
boolean feedbackGood = true;

void setup() {
  size(480, 750);
  noSmooth();
  textFont(createFont("Monospaced", 18));
  newTrash();
}

void draw() {
  scale(3);

  if (screen == TITLE) {
    drawTitleScreen();
  } else if (screen == INSTRUCTIONS) {
    drawInstructionsScreen();
  } else if (screen == GAME) {
    drawGameScreen();
  } else if (screen == GAME_OVER) {
    drawGameOverScreen();
  }
}

void drawTitleScreen() {
  drawEnvironment();

  fill(35, 55, 55);
  textAlign(CENTER);
  textSize(16);
  text("TRASH", 81, 75);
  text("IT!", 81, 95);

  fill(255, 220, 95);
  text("TRASH", 80, 74);
  text("IT!", 80, 94);

  drawTrash(16, 55, 125);
  drawTrash(17, 105, 125);
  drawTrash(18, 80, 130);

  fill(255);
  textSize(5);
  text("A PIXEL SORTING ADVENTURE", 80, 166);

  fill(255, 220, 95);
  textSize(7);
  text("CLICK TO START", 80, 205);
}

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
  text("HOW TO PLAY", 80, 156);

  textSize(5);
  text("1. A RANDOM TRASH ITEM WILL POP UP.", 80, 169);
  text("2. IDENTIFY ITS CORRECT CATEGORY.", 80, 179);
  text("3. CLICK ONE OF THE THREE BINS.", 80, 189);
  text("4. EARN 10 POINTS PER RIGHT ANSWER.", 80, 199);
  text("5. GET 3 WRONG ANSWERS = GAME OVER.", 80, 209);

  fill(75, 120, 65);
  textSize(6);
  text("CLICK TO PLAY!", 80, 232);
}

void drawGameScreen() {
  drawEnvironment();
  drawHUD();

  fill(45, 55, 55);
  rect(13, 48, 134, 103);

  fill(255, 238, 190);
  rect(15, 50, 130, 99);

  fill(90, 65, 45);
  textAlign(CENTER);
  textSize(7);
  text("WHAT IS THIS TRASH?", 80, 64);

  float popSize = 1.0 + sin(frameCount * 0.09) * 0.06;

  pushMatrix();
  translate(80, 91);
  scale(popSize);
  drawTrash(currentTrash, 0, 0);
  popMatrix();

  fill(90, 65, 45);
  textSize(6);
  text(trashNames[currentTrash], 80, 124);

  if (feedbackTimer > 0) {
    if (feedbackGood) {
      fill(40, 135, 60);
    } else {
      fill(210, 65, 65);
    }

    textSize(5);
    text(feedback, 80, 139);
    feedbackTimer--;
  } else {
    fill(110, 95, 75);
    textSize(5);
    text("CHOOSE THE CORRECT CATEGORY!", 80, 139);
  }

  textAlign(CENTER);
  fill(255, 230, 130);
  textSize(5);
  text("CLASSIFY THE TRASH!", 80, 177);

  drawBin(5, 185, 0);
  drawBin(57, 185, 1);
  drawBin(109, 185, 2);

  fill(255);
  textSize(5);
  text("CORRECT ANSWERS: " + correct, 80, 244);
}

void drawHUD() {
  fill(35, 55, 55);
  rect(0, 0, 160, 36);

  fill(45, 85, 85);
  rect(1, 1, 158, 34);

  fill(255, 230, 130);
  textAlign(LEFT);
  textSize(7);
  text("TRASH IT!", 5, 13);

  fill(255);
  textSize(5);
  text("SCORE: " + score, 5, 25);

  fill(255, 220, 95);
  textAlign(CENTER);
  text("HIGHEST SCORE: " + highestScore, 80, 25);

  fill(255, 160, 140);
  textAlign(RIGHT);
  text("WRONG: " + mistakes + "/3", 155, 25);
}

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
  text("TOO MANY WRONG ANSWERS!", 80, 108);
  text("FINAL SCORE: " + score, 80, 128);
  text("HIGHEST SCORE: " + highestScore, 80, 145);
  text("CORRECT SORTS: " + correct, 80, 158);

  fill(75, 150, 85);
  rect(32, 175, 96, 15);

  fill(255);
  textSize(6);
  text("PLAY AGAIN", 80, 185);

  fill(90, 65, 45);
  textSize(5);
  text("CLICK TO RETURN TO TITLE", 80, 216);
}

void drawEnvironment() {
  background(115, 195, 235);
  noStroke();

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

  drawFlower(10, 190);
  drawFlower(32, 225);
  drawFlower(145, 220);
  drawFlower(120, 180);
  drawFlower(45, 130);
  drawFlower(115, 145);

  drawGrass();
}

void drawCloud(int x, int y) {
  noStroke();

  fill(255);
  rect(x, y, 17, 6);
  rect(x + 4, y - 4, 8, 5);
  rect(x + 13, y + 2, 7, 4);

  fill(225, 240, 245);
  rect(x + 3, y + 5, 14, 2);
}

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

void newTrash() {
  currentTrash = int(random(trashNames.length));
}

void drawTrash(int item, int x, int y) {
  noStroke();

  if (item == 0) {
    fill(240, 205, 40);
    rect(x - 10, y, 20, 5);
    rect(x - 7, y + 5, 15, 4);
    rect(x - 3, y + 9, 8, 4);
    fill(100, 65, 30);
    rect(x - 10, y, 3, 3);
  }

  else if (item == 1) {
    fill(220, 90, 50);
    rect(x - 7, y, 14, 15);
    fill(245, 210, 145);
    rect(x - 5, y + 4, 10, 7);
    fill(80, 130, 50);
    rect(x, y - 3, 3, 4);
  }

  else if (item == 2) {
    fill(50, 140, 55);
    rect(x - 10, y + 3, 20, 5);
    rect(x - 5, y - 2, 10, 15);
    fill(120, 180, 70);
    rect(x - 2, y, 3, 10);
  }

  else if (item == 3) {
    fill(245, 235, 205);
    rect(x - 10, y + 4, 9, 10);
    rect(x + 2, y + 4, 9, 10);
    fill(220, 205, 175);
    rect(x - 7, y + 7, 4, 3);
    rect(x + 4, y + 7, 4, 3);
  }

  else if (item == 4) {
    fill(65, 155, 65);
    rect(x - 10, y + 5, 10, 10);
    rect(x + 1, y + 3, 9, 12);
    fill(235, 135, 55);
    rect(x - 5, y, 8, 8);
    fill(245, 195, 70);
    rect(x + 4, y + 8, 8, 5);
  }

  else if (item == 5) {
    fill(235, 235, 220);
    rect(x - 10, y + 8, 19, 3);
    rect(x - 6, y + 4, 3, 5);
    rect(x - 2, y + 3, 3, 6);
    rect(x + 2, y + 3, 3, 6);
    rect(x + 6, y + 4, 3, 5);
    rect(x + 8, y + 4, 5, 10);
  }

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

  else if (item == 7) {
    fill(235, 145, 45);
    rect(x - 10, y + 5, 20, 5);
    rect(x - 6, y + 1, 12, 5);
    rect(x - 3, y + 10, 10, 4);
    fill(250, 200, 70);
    rect(x - 5, y + 6, 9, 3);
  }

  else if (item == 8) {
    fill(230, 65, 120);
    rect(x - 9, y + 3, 18, 12);
    rect(x - 13, y, 4, 18);
    rect(x + 9, y, 4, 18);
    fill(245, 220, 60);
    rect(x - 3, y + 6, 6, 5);
  }

  else if (item == 9) {
    fill(220, 225, 235);
    rect(x - 10, y + 5, 20, 15);
    rect(x - 6, y, 4, 7);
    rect(x + 2, y, 4, 7);
    fill(170, 195, 215);
    rect(x - 5, y + 10, 10, 2);
  }

  else if (item == 10) {
    fill(245);
    rect(x - 9, y, 18, 18);
    rect(x - 6, y + 18, 12, 3);
    fill(190);
    rect(x - 6, y + 5, 12, 2);
  }

  else if (item == 11) {
    fill(225, 220, 205);
    quad(x - 10, y + 5, x - 3, y, x + 1, y + 10, x - 7, y + 15);
    quad(x + 2, y + 5, x + 9, y + 2, x + 11, y + 13, x + 4, y + 17);
    fill(150, 175, 190);
    rect(x - 5, y + 5, 3, 3);
    rect(x + 5, y + 8, 3, 3);
  }

  else if (item == 12) {
    fill(245, 185, 60);
    rect(x - 9, y, 18, 20);
    fill(225, 80, 65);
    rect(x - 7, y + 4, 14, 4);
    fill(255);
    rect(x - 5, y + 11, 10, 2);
  }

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

  else if (item == 14) {
    fill(245, 235, 210);
    rect(x - 10, y + 6, 19, 5);
    fill(190, 115, 70);
    rect(x + 4, y + 6, 5, 5);
    fill(125);
    rect(x - 10, y + 6, 3, 5);
  }

  else if (item == 15) {
    fill(70, 115, 190);
    rect(x - 10, y + 2, 9, 19);
    rect(x + 2, y + 2, 9, 19);
    fill(245, 195, 90);
    rect(x - 7, y + 5, 3, 8);
    rect(x + 5, y + 5, 3, 8);
  }

  else if (item == 16) {
    fill(90, 190, 230);
    rect(x - 6, y + 3, 12, 17);
    rect(x - 3, y, 6, 4);
    fill(220);
    rect(x - 4, y + 8, 8, 3);
    fill(50, 130, 185);
    rect(x - 3, y - 2, 6, 3);
  }

  else if (item == 17) {
    fill(170);
    rect(x - 9, y + 2, 18, 17);
    fill(220);
    rect(x - 8, y, 16, 3);
    rect(x - 8, y + 18, 16, 3);
    fill(100);
    rect(x - 2, y + 5, 4, 8);
  }

  else if (item == 18) {
    fill(235, 225, 195);
    rect(x - 12, y, 24, 20);
    fill(90, 85, 75);
    rect(x - 9, y + 3, 18, 3);
    rect(x - 9, y + 9, 7, 2);
    rect(x + 1, y + 9, 8, 2);
    rect(x - 9, y + 14, 18, 2);
  }

  else if (item == 19) {
    fill(165, 105, 55);
    rect(x - 12, y + 2, 24, 17);
    fill(205, 150, 90);
    rect(x - 9, y + 5, 18, 11);
    fill(125, 80, 45);
    rect(x - 7, y + 8, 14, 2);
  }

  else if (item == 20) {
    fill(90, 175, 125);
    rect(x - 6, y + 5, 12, 15);
    rect(x - 3, y, 6, 7);
    fill(175, 225, 190);
    rect(x - 3, y + 8, 3, 8);
    fill(65, 125, 85);
    rect(x - 3, y - 2, 6, 3);
  }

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

void drawBin(int x, int y, int type) {
  noStroke();

  color binColor;

  if (type == 0) {
    binColor = color(75, 180, 85);
  } else if (type == 1) {
    binColor = color(235, 125, 65);
  } else {
    binColor = color(65, 155, 225);
  }

  fill(40, 55, 60);
  rect(x, y, 46, 52);

  fill(binColor);
  rect(x + 2, y + 2, 42, 48);

  fill(255, 255, 255, 75);
  rect(x + 3, y + 3, 40, 4);

  fill(255);
  textAlign(CENTER);
  textSize(5);

  if (type == 0) {
    text("BIO", x + 23, y + 13);
    text("DEGRADABLE", x + 23, y + 21);
  } else if (type == 1) {
    text("NON-BIO", x + 23, y + 13);
    text("DEGRADABLE", x + 23, y + 21);
  } else {
    text("RECYCLABLE", x + 23, y + 17);
  }

  fill(40, 65, 70);
  rect(x + 13, y + 29, 20, 14);

  fill(245);
  rect(x + 15, y + 31, 16, 10);

  fill(binColor);
  rect(x + 17, y + 33, 12, 6);
}

void checkBinClick(int mx, int my) {
  if (my < 185 || my >= 237) {
    return;
  }

  int chosenBin = -1;

  if (mx >= 5 && mx < 51) {
    chosenBin = 0;
  } else if (mx >= 57 && mx < 103) {
    chosenBin = 1;
  } else if (mx >= 109 && mx < 155) {
    chosenBin = 2;
  }

  if (chosenBin == -1) {
    return;
  }

  boolean isCorrect =
    chosenBin == trashTypes[currentTrash] ||
    chosenBin == trashTypes2[currentTrash];

  if (isCorrect) {
    score += 10;
    correct++;

    if (score > highestScore) {
      highestScore = score;
    }

    showFeedback("CORRECT! +10 POINTS", true);
  } else {
    mistakes++;

    String answer;

    if (trashTypes2[currentTrash] == -1) {
      answer = typeLabels[trashTypes[currentTrash]];
    } else {
      answer = typeShort[trashTypes[currentTrash]] + " / "
             + typeShort[trashTypes2[currentTrash]];
    }

    showFeedback("WRONG! IT IS " + answer, false);
  }

  if (mistakes >= 3) {
    screen = GAME_OVER;
  } else {
    newTrash();
  }
}

void showFeedback(String message, boolean good) {
  feedback = message;
  feedbackGood = good;
  feedbackTimer = 60;
}

void resetGame() {
  score = 0;
  mistakes = 0;
  correct = 0;
  feedbackTimer = 0;

  newTrash();
}

void mousePressed() {
  int mx = mouseX / 3;
  int my = mouseY / 3;

  if (screen == TITLE) {
    screen = INSTRUCTIONS;
  } else if (screen == INSTRUCTIONS) {
    resetGame();
    screen = GAME;
  } else if (screen == GAME) {
    checkBinClick(mx, my);
  } else if (screen == GAME_OVER) {
    resetGame();
    screen = TITLE;
  }
}
