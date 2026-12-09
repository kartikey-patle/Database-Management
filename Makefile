CXX      ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall -Wextra

all: cli test

cli: main_cli.cpp bptree.hpp database.hpp
	$(CXX) $(CXXFLAGS) -o bptree_cli main_cli.cpp

test: test_bptree.cpp bptree.hpp
	$(CXX) $(CXXFLAGS) -o test_bptree test_bptree.cpp
	./test_bptree

gui: main_gui.cpp bptree.hpp database.hpp
	$(CXX) $(CXXFLAGS) -o bptree_gui main_gui.cpp `pkg-config --cflags --libs gtk+-3.0`

clean:
	rm -f bptree_cli test_bptree bptree_gui
