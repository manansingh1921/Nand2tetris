// Amrik Singh - Roll No. 2501410084
// K=84; starts at row 84, height=20 rows, width=16 pixels (one word).
// Draw while any key is pressed; clear when no key is pressed.

(LOOP)
    @KBD
    D=M
    @DRAW
    D;JNE

    // No key: clear the 20-word vertical strip.
    @19072
    D=A
    @R14
    M=D
    @20
    D=A
    @R15
    M=D

(CLEAR_LOOP)
    @R14
    A=M
    M=0
    @32
    D=A
    @R14
    M=D+M
    @R15
    MD=M-1
    @CLEAR_LOOP
    D;JGT
    @LOOP
    0;JMP

(DRAW)
    // Key pressed: draw the 20-word vertical strip in black.
    @19072
    D=A
    @R14
    M=D
    @20
    D=A
    @R15
    M=D

(DRAW_LOOP)
    @R14
    A=M
    M=-1
    @32
    D=A
    @R14
    M=D+M
    @R15
    MD=M-1
    @DRAW_LOOP
    D;JGT
    @LOOP
    0;JMP
