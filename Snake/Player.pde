//*
class Player {
  int l = 3;
  int i, j;

  int w;
  int x = 0, y = 0;
  int vx, vy;
  int v = 0;
  
  Player(int W, int X, int Y){
    w = W;

    x = X;
    y = Y;

    i = getI(X);
    j = getI(Y);

    v = floor(W/12);
    vx = 1;
    vy = 0;
    
  }

  void show(){
    rect(x, y, w + l*vx, w + l*vy);
  }

  void update(){
    x = x + vx*v;
    y = y + vy*v;

    //this should bind the head of the snake to the I and J grid
    int currI = getI(x);
    int currJ = getI(y);
    if(currI != i || currJ != j){
      movement();
      i = currI;
      j = currJ;
    }
  }
  
  void movement(){
    if(key == 'w' || key == 's'){
      //move up if not moving down
      
      if( vy == 0){
        if(key == 'w')
          vy = -1;
        else
          vy = 1;
      }
      vx = 0;
    }
    if(key == 'a' || key == 'd'){
      //move up if not moving down
      
      if( vx == 0){
        if(key == 'a')
          vx = -1;
        else
          vx = 1;
      }
      vy = 0;
    }
  }

}
//*/
class Cell {
  boolean occupied, fruit;
  boolean snake = false;

  Cell(){
    occupied = false;
    fruit = false;

  }

  boolean empty(){
    return !occupied;
  }//return true if !occupied

  void show(){
   if ( snake ){  
      // draw snake 
      return;
    }
   if(fruit){
      //drawFruit
      return;
    }

  }//display either empty snake or fruit

  void addFruit(){
    fruit = true;
  }//toggle this cell to show fruit




}