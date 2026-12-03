@R0
D=M
@counter
M=D

@SCREEN
D=A
@address
M=D

(LOOP)
@counter
D=M
@END
D;JEQ

@address
A=M
M=-1

@address
D=M
@32
D=D+A
@address
M=D

@counter
M=M-1

@LOOP
0;JMP

(END)
@END
0;JMP
