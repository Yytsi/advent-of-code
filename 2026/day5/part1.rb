m=`dd`.split
v=[]
m.product(m,m){|q|c=0
q.map{|a|x,y=a.scan /\d/;x=x.to_i
eval ?c+["*=x","/=x","=c.to_s.tr x.to_s,y","=c.to_s 8","/=10","=c*10+x"][(0..5).find{a["*/>ob["[_1]]}]
v<<c=c.to_i}}
p (v&v-[p]).sum