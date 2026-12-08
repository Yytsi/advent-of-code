s,a,l=`dd`.scan /[a-z]+$|\d+/
k,n=s.size,0
s+=s[n,n+=1].reverse while n<8000
$><<(?0...l).map{s[((b=((2*(j=(10**14+(a=a.to_i+1)-1)-k))**0.5).round)*(b+3))/2-j-1]}*""