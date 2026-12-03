r=0...n=(g=$<.read.split).size
k=0
r.map{|y|r.map{|x|r.map{|s|k+=1if y+(s+=1)<n&&x+s<n&&[g[y][x],g[y+s][x],g[y][x+s],g[y+s][x+s]].all?{_1<?.}}}}
p k