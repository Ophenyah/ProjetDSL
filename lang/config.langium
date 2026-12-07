grammar MovementsInit


entry Model: "{" "size:" size=INT
        (time?="timetravel")?
        (is3D?="3D")?
       "players:" player+=Player+
       "promotionRows:" rows=INT
      "pieces:" "[" pieces+=Piece+ "]"  "}" plateau=Plateau coup=Coup;



Plateau: "{" placed+=PlacedPiece+ "}";

//Cross refs
Piece: "P(" name=STRING shortName=STRING (rank=INT)? movement=STRING  promotesTo=[Piece:ID]? ")"; 


Player: name=STRING;

PlacedPiece: "(" x=INT y=INT z=INT p=[Piece:ID] pla=[Player:ID] direction=Direction ")";


Direction returns string: 'N' | 'S' | 'E' | 'W';


Coup: rounds+=Round+;

Round: moves+=Move+ checkmates+=Checkmate+;

Move: piece=[Piece:ID] (origin=Place)? mov=Mouvement destination=Place (Promotion?="+")?;


Checkmate: "checkmate" ch=[Player:ID]  "by" c2=[Player:ID];


Mouvement returns string: '-' | 'x' | '*';

Place: "(" x=INT y=INT z=INT (timeLine=INT)? (epoque=INT)? ")";



hidden terminal WS: /\s+/;
terminal ID: /[_a-zA-Z][\w_]*/;
terminal STRING: /"[^"]*"|'[^']*'/;

terminal INT: /[0-9]+/;

hidden terminal ML_COMMENT: /\/\*[\s\S]*?\*\//;
hidden terminal SL_COMMENT: /\/\/[^\n\r]*/;