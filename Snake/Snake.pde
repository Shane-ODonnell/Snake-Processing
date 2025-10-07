//player Snake

PImage background;
boolean paused = true;
int w;
int rows = 10;
Player snake;
Cell[][] grid;

void setup(){
  size(1000, 1000);
  w = width/rows;
  background = loadImage("Snake-Board.png");

  snake = new Player(w, getX(3), getX(5));

  grid = new Cell [rows][rows];

  for(int i = 0; i < rows;  i++){
    for(int j = 0; j < rows; j++){
      grid[i][j] = new Cell();
    }
  }

  image(background, 0, 0, width, height);
}

void draw(){
  snake.show();
  if(!paused){
  
  
    refresh();

  }//close pause menu
}

void keyPressed(){
  //snake.movement();
  if(key == 'p')
    paused = !paused;
}

void refresh(){
  //image(background, 0, 0, width, height);
  snake.update();
  snake.show();

  for(int i = 0; i < rows; i++){
    for(int j = 0; j < rows; j++){
      grid[i][j].show();
    }
  }

}

void mousePressed(){
  println("X is: " + mouseX + " Y is: " + mouseY);
  println("I is: " + getI(mouseX) + " J is: " + getI(mouseY));
}

int getI(int x){
  for(int i = 1; i <= 10; i++){
    if( x < i*w ){
      return i;
    }
  }
  return -1;
}

int getX(int i){
  return i*w;
}