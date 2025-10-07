//*
class player {
  int l = 3;
  int i, j;
  
  int x = 0, y = 0;
  int vx, vy;
  
  

  void show(){
    //rect(x, y, 10,10);
  }

  void update(){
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
