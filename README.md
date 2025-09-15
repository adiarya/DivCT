**Source Code for the paper**:
[A parallel and memory efficient algorithm for constructing the contour tree](https://ieeexplore.ieee.org/document/7156387) Adity Acharya, Vijay Natarajan, IEEE PacificVis

**Requirements**:   Matlab to run subdiv.m This divides the domain into required parts, and generates the shell scripts
                    gnu parallel to run shell scripts in parallel. `(wget -O - pi.dk/3 || curl pi.dk/3/ || fetch -o - http://pi.dk/3) | bash`
                    gcc compiler to compile the code
                    omp for parallelism within the code
                    source folder contains the source code to generate and stitch the trees
                    tmpfs of appropriate size to store intermediate files speeds up the computation
              
Source code  for generating the trees: serialct.c, and stitching them stitch.c in source folder. Makefile is included to compile the code.

Shell scripts for foot.raw 128x128x128 domain are already provided. Compiled binaries are also provided.

**Complete Workflow**:
1. subdiv.m divides the domain into required parts
2. Install gnu parallel: `(wget -O - pi.dk/3 || curl pi.dk/3/ || fetch -o - http://pi.dk/3) | bash`
3. `cd source; make`
4. change the parameters in source/params.txt
5. `./run.sh`

In general:

1. To run serialct use: `serialct ./rawfile dimx dimy dimz outputfile subdomainid`
    outputfile contains the join and split tree in form of parent array 
    f.final contains join and split tree of the global domain
2. To run stitch use: `./stitch domain1file domain2file domain1+2file merge;` merge is a boolean to indicate if the trees are to be cleaned and merged
3. contour-tree.txt contains the final contour tree in the form of an adjacency list
