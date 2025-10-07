//player Snake

PImage background;

int w = 50;

void setup(){
  size(500, 500);
  background(150);
  
  background = loadImage("Snake-Board.png");
  rectMode(CENTER);
}

void draw(){
  
  refresh();
 
}

void keyPressed(){
  //movement();
}

void refresh(){
  background(150);

  //snake.show();
  image(background, 0, 0, width, height);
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