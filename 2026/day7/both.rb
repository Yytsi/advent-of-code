require"z3"
e=*$<
v=Hash.new{|h,k|h[k]=Z3.Real k}
z=Z3::Solver.new
(j=0,1).map{|i|e.map{|s|
a,b,c=(w=s.scan(/[A-Z]+/).map{v[_1+i.to_s]})
d=s.scan(/-?\d+/).map(&:to_i)[i]
eval"z.assert "+["a==d","b+d==a","a*2==b+c"][w.size-1]}}
["SHOVEL","X"].map{|t|puts j.map{(z.satisfiable?&&z.model)[v[t+_1.to_s]].inspect[/\d+/]}*?,}