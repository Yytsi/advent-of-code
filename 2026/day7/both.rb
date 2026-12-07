require"z3"
e=*$<
z,v=Z3::Solver.new,{}
(j=?0,?1).map{|i|e.map{|s|w=s.scan /[A-Z]+/
a,b,c=w.map{v[l=_1+i]||v[l]=Z3.Real(l)}
d=s.slice!(/-?\d+/).to_i
z.assert eval"a=="+"d+b+c-a"[2%n=w.size,n+5%n]}}
["SHOVEL",?X].map{|t|puts j.map{z.satisfiable?&&z.model[v[t+_1]].inspect[/\d+/]}*?,}