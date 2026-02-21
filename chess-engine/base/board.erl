-module(board).
-export([new/0]).

new() -> 
    {
        {br,bn,bb,bk,bq,bb,bn,br},
        {bp,bp,bp,bp,bp,bp,bp,bp},
        {e,e,e,e,e,e,e,e},
        {e,e,e,e,e,e,e,e},
        {e,e,e,e,e,e,e,e},
        {e,e,e,e,e,e,e,e},
        {wp,wp,wp,wp,wp,wp,wp,wp},
        {wr,wn,wb,wq,wk,wb,wn,wr}
    }.