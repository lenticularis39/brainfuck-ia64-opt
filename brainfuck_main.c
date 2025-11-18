#include <stdio.h>
#include <stdlib.h>

#define MEMSIZE (64*1024)

int memory[MEMSIZE];
void **ip;

extern void *op1, *op2, *op3, *op4, *op5, *op6, *op7, *op8, *op0, *next;
extern void brainfuck();

void compile(const char *p) {
	void **ip2 = ip;
	int loop = 1;

	while (loop) {
		switch (*p) {
		case '>':
			*ip2 = &op1;
			break;
		case '<':
			*ip2 = &op2;
			break;
		case '+':
			*ip2 = &op3;
			break;
		case '-':
			*ip2 = &op4;
			break;
		case '.':
			*ip2 = &op5;
			break;
		case ',':
			*ip2 = &op6;
			break;
		case '[':
			*ip2 = &op7;
			break;
		case ']':
			*ip2 = &op8;
			break;
		case '\0':
			*ip2 = &op0;
			loop = 0;
			break;
		default:
			*ip2 = &next;
			break;
		}
		p++;
		ip2++;
	}
}

int main(int argc, char **argv) {
	FILE *f;
	char *b;
	int l, i;

	memory[0] = 0x42;

	if (argc != 2) {
		fprintf(stderr, "Usage: %s <source-file>\n", argv[0]);
		return 1;
	}

	f = fopen(argv[1], "r");
	if (!f) {
		perror("Error opening file");
		return 1;
	}
	l = 4096;
	b = malloc(l);
	if (!b)
		return -1;

	i = 0;
	while (!feof(f)) {
		if (i >= l + 1) {
			l *= 2;
			b = realloc(b, l);
			if (!b)
				return -1;
		}
		if (fread(b + i, 1, 1, f) < 0) {
			perror("Error reading file");
			return 1;
		}
		i++;
	}

	b[i] = '\0';
	ip = calloc(sizeof(long), i + 1);
	compile(b);
	brainfuck();

	return 0;
}
