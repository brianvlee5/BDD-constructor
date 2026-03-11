all: Bdd

CXX = g++
LINKFLAGS = -pedantic -Wall -fomit-frame-pointer -funroll-all-loops -O3 -g

Bdd: main.o parser.o 
	$(CXX) $(LINKFLAGS) main.o parser.o -o Bdd
main.o: main.cpp
	$(CXX) $(LINKFLAGS) -DCOMPILETIME="\"`date`\"" main.cpp -c  
parser.o: parser.cpp parser.h
	$(CXX) $(LINKFLAGS) parser.cpp -c

test1:
	./Bdd ../testcase/h1.txt ../testcase/out_h1.txt

test3:
	./Bdd ../testcase/h3.txt ../testcase/out_h3.txt

clean:
	rm -rf *.o *.gch Bdd






