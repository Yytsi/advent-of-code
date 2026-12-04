s=$<.read.chars-["\n"]
p (1..~/$/).find{|l|l.times.all?{(s[(_1..)%l]-[??]).uniq.size<2}&&l}