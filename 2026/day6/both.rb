g=Hash.new u=[]
$<.map{|s|u|=f=s.scan /\d+/
c,*r=f.map &:to_i
g[c]+=[*r]
r.map{g[_1]+=[c]}}
D,j={},(u.size**0.5).to_i-1
g.map{|k,v|d={k=>m=0}
q=[k]
q.each{|x|g[x].map{d[_1]||(m=[m,d[_1]=d[x]+1].max;q<<_1)}}
D[k]=d
m==j&&p(k)}
l,o=[1,2].map{|c|g.find{|k,r|r.size<3&&D[k][c]==(1..3).map{D[k][_1]}.min}[0]}
$><<"#{20+y=(D[o][e=2026]-j+b=D[l][e])/2},#{b-y+26}"