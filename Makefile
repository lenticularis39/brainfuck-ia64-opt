CFLAGS=-O2 -g
OBJS=brainfuck_main.o brainfuck_interp.o

brainfuck: $(OBJS)
	$(CC) $(OBJS) -o brainfuck

brainfuck_interp.o: brainfuck_interp.s

.PHONY: clean

clean:
	rm -f $(OBJS)
