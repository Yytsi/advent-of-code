r=0...n=(g=$<.read.split).size
p r.sum{|y|r.sum{|x|r.sum{|s|y+(s+=1)<n&&x+s<n&&[g[y][x],g[y+s][x],g[y][x+s],g[y+s][x+s]].all?{_1<?.}?1:0}}}