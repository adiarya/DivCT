#compute the trees for subdomains
parallel --progress ::: "./serialct Data/fo_1_129_129_129.raw 129 129 129 Data/f1 1" "./serialct Data/fo_2_129_128_129.raw 129 128 129 Data/f2 2" "./serialct Data/fo_3_128_129_129.raw 128 129 129 Data/f3 3" "./serialct Data/fo_4_128_128_129.raw 128 128 129 Data/f4 4" "./serialct Data/fo_5_129_129_128.raw 129 129 128 Data/f5 5" "./serialct Data/fo_6_129_128_128.raw 129 128 128 Data/f6 6" "./serialct Data/fo_7_128_129_128.raw 128 129 128 Data/f7 7" "./serialct Data/fo_8_128_128_128.raw 128 128 128 Data/f8 8"

#Stitch them 
#4th input to stitch indicates whether to prune and merge the join and split trees

parallel ::: "./stitch Data/f1 Data/f2 Data/f1.1 0" "./stitch Data/f3 Data/f4 Data/f3.1 0" "./stitch Data/f5 Data/f6 Data/f5.1 0" "./stitch Data/f7 Data/f8 Data/f7.1 0"
parallel ::: "./stitch Data/f1.1 Data/f3.1 Data/f1.2 0" "./stitch Data/f5.1 Data/f7.1 Data/f5.2"
./stitch Data/f1.2 Data/f5.2 Data/f.final 1
