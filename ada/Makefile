BIN   := bin/aoc
FLAGS := -gnat2022 -gnatwaF -gnata -g -O2

.PHONY: build run clean

build:
	@mkdir -p bin obj
	@# built from obj/ so that generated files stay there
	cd obj && gnatmake -q $(FLAGS) -I../src -I../src/days -o ../$(BIN) ../src/main.adb -bargs -E

# make run          -> interactive menu
# make run DAY=3    -> run a single day
run: build
	@./$(BIN) $(DAY)

clean:
	rm -rf bin obj
