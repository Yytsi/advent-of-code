r=0...n=(g=$<.read.split).size
p r.sum{|y|r.sum{|x|r.sum{|a|r.sum{|b|(0..3).all?{q,e=_1[0],_1[1]
0<=(w=x+q*a-e*-~b)&&w<n&&(h=y+q*-~b+e*a)<n&&g[h][w]<?.}?1:0}}}}