z,l,f,n={},{},{}
`dd`.scan(/Room \"(.)\":\n\n((?:(?:.+)\n)+)\n(((.+)(\n|$))+)/){|t,r,m|n=(z[t]=r.split).size;l[t]=m.split}
(0..9).map{|o|v,r={},0..3;z.keys.map{|e|h=o<1?l[e]:z[e];g=Hash.new []
(m=0...n).map{|y|m.map{|x|r.map{|i|r.map{|j|
g[[y,x,i]]|=[[[y,x,j],f[[h[y][x],i,j]]||0],[[b=y+2-5/~i%4,w=x+i%3+i/-3,j],j==i^1&&b%n==b&&w%n==w&&h[b][w]!=?#&&h[y][x]!=?#&&1||c=1e99]]}}}}
r.map{|i|d,q={},[[0,[*(s=->i{[(m=[0,n-1,n/2,n/2])[i],m[~i]]})[i],i]]]
(c,u=q.shift;d[u]||=(g[u].each{|v,w|d[v]||q.insert(q.bsearch_index{|d,_|d>c+w}||-1,[c+w,v])};c))while q[0]
r.map{|j|v[[e,i,j]]||=d[[*s[j],j]]||c}}};f=v}
p f[[?T,3,2]]