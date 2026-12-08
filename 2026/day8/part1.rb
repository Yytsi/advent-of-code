s,t,l=`dd`.scan /[a-z]+$|\d+/
t=t.to_i
l=l.to_i
n=0
s+=s[n,n+=1].reverse while s.size<t+l
$><<s[t-1,l]