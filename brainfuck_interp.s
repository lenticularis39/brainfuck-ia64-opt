	.text
	.align 16
	.global brainfuck#
	.global op0#
	.global op1#
	.global op2#
	.global op3#
	.global op4#
	.global op5#
	.global op6#
	.global op7#
	.global op8#
	.global next#

	.type	brainfuck#, @function
	.proc brainfuck#
brainfuck:
	.prologue
	.vframe r2
	alloc loc0	= ar.pfs, 0, 3, 2, 0
        .save ar.pfs, loc0
        .save rp, loc1
	mov r2 		= r12
	mov loc1	= rp
	.body
// brainfuck() START
	// r15 = xlated program, r16 = data/memory
	addl r15	= @ltoff(ip#), gp
	addl r16	= @ltoff(memory#), gp
	;;
	// read linking table entries
	ld8 r15		= [r15]		// initial ip (instruction pointer) address
	ld8 r16		= [r16]		// memory array address
	;;
	ld8 r15		= [r15] 	// initial ip (value)
	;;
start:
	ld8 r17		= [r15]		// current "instruction" = branch address
	;;
	mov b5		= r17
	;;
	br.sptk		b5
op0:
	// end of program (\0)
	br.sptk 	end
op1:
	// >
	adds loc2	= 1, loc2
	br.sptk		next
op2:
	// <
	adds loc2	= -1, loc2
	br.sptk		next
op3:
	// +
op4:
	// -
op5:
	// .
op6:
	// ,
op7:
	// [
op8:
	// ]
next:
	adds r15	= 8, r15
	br.sptk		start
end:
// brainfuck() END
	mov rp		= loc1
	.restore sp
	mov r12		= r2
	mov ar.pfs	= loc0
	br.ret.sptk.many rp
	;;
	.endp brainfuck#
