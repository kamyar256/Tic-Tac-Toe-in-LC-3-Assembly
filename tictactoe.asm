.ORIG x3000

            JSR CLEAR
            AND R1, R1, #0
            ADD R5, R1, #9
            LD R7, CELL_CHECK
LOOP_CELL   STR R1, R7, #0
            ADD R7, R7, #1
            ADD R5, R5, #-1
            BRp LOOP_CELL

        LD R0, THIRTY
        JSR DRAWH
        ADD R0, R0, R0
        JSR DRAWH

        LD R0, THIRTY
        JSR DRAWV
        ADD R0, R0, R0
        JSR DRAWV

RETRY_X JSR TURN_X
        JSR GETMOV
        ADD R1, R0, #-9
        BRz DONE
        ADD R1, R1, #10
        BRnz RETRY_X
        LD R2, CELL_CHECK
        ADD R2, R2, R0
        LDR R1, R2, #0
        BRnp RETRY_X
        ADD R1, R1, #1
        STR R1, R2, #0
        JSR DRAWB

RETRY_O JSR TURN_O
        JSR GETMOV
        ADD R1, R0, #-9
        BRz DONE
        ADD R1, R1, #10
        BRnz RETRY_O
        LD R2, CELL_CHECK
        ADD R2, R2, R0
        LDR R1, R2, #0
        BRnp RETRY_O
        ADD R1, R1, #2
        STR R1, R2, #0
        JSR DRAWB

        BRnzp RETRY_X

DONE    HALT

DRAWB       STI R0, REGSAVE_0
            STI R1, REGSAVE_1
            STI R2, REGSAVE_2
            STI R3, REGSAVE_3
            STI R4, REGSAVE_4
            STI R5, REGSAVE_5
            STI R6, REGSAVE_6
            LD R2, CELL_CHECK
            ADD R2, R2, R0
            AND R4, R4, #0
            ADD R4, R4, #1
            STR R4, R2, #0
            LD R3, IMG_X_DATA
            ADD R1, R1, #-1
            BRz DRAWB_START
            LD R3, IMG_O_DATA
DRAWB_START LD R6, TWENTY
            LD R5, TWENTY
            LEA R2, BLOCK_0
            ADD R2, R2, R0
            LDR R2, R2, #0
            LD R1, ONETWOEIGHT
            LD R0, TWENTY_NEG
DRAW_LOOP   LDR R4, R3, #0 ; GET COLOR VALUE
            STR R4, R2, #0
            ADD R2, R2, #1
            ADD R3, R3, #1
            ADD R5, R5, #-1
            BRp DRAW_LOOP
            LD R5, TWENTY
            ADD R2, R2, R1
            ADD R2, R2, R0
            ADD R6, R6, #-1
            BRp DRAW_LOOP
            LDI R0, REGSAVE_0
            LDI R1, REGSAVE_1
            LDI R2, REGSAVE_2
            LDI R3, REGSAVE_3
            LDI R4, REGSAVE_4
            LDI R5, REGSAVE_5
            LDI R6, REGSAVE_6
            RET

DRAWH       STI R0, REGSAVE_0
            STI R1, REGSAVE_1
            STI R2, REGSAVE_2
            STI R3, REGSAVE_3
            STI R4, REGSAVE_4
            STI R5, REGSAVE_5
            STI R6, REGSAVE_6
            LD R1, ONETWOEIGHT
            LD R2, PIXEL
            LD R4, WHITE
            LD R5, NINETY
            AND R0, R0, R0
            BRz DRAWH_LOOP
Y_LOOP      ADD R2, R2, R1
            ADD R0, R0, #-1
            BRp Y_LOOP
DRAWH_LOOP  STR R4, R2, #0
            ADD R2, R2, #1
            ADD R5, R5, #-1
            BRp DRAWH_LOOP
            LDI R0, REGSAVE_0
            LDI R1, REGSAVE_1
            LDI R2, REGSAVE_2
            LDI R3, REGSAVE_3
            LDI R4, REGSAVE_4
            LDI R5, REGSAVE_5
            LDI R6, REGSAVE_6
            RET

DRAWV       STI R0, REGSAVE_0
            STI R1, REGSAVE_1
            STI R2, REGSAVE_2
            STI R3, REGSAVE_3
            STI R4, REGSAVE_4
            STI R5, REGSAVE_5
            STI R6, REGSAVE_6
            LD R1, ONETWOEIGHT
            LD R2, PIXEL
            LD R4, WHITE
            LD R6, NINETY
            ADD R2, R2, R0
DRAWV_LOOP  STR R4, R2, #0
            ADD R2, R2, R1
            ADD R6, R6, #-1
            BRp DRAWV_LOOP
            LDI R0, REGSAVE_0
            LDI R1, REGSAVE_1
            LDI R2, REGSAVE_2
            LDI R3, REGSAVE_3
            LDI R4, REGSAVE_4
            LDI R5, REGSAVE_5
            LDI R6, REGSAVE_6
            RET

CLEAR       AND R4, R4, #0
            LD R0, NUM_PIXELS
            LD R2, PIXEL
CLR_LOOP    STR R4, R2, #0
            ADD R2, R2, #1
            ADD R0, R0, #-1
            BRp CLR_LOOP
            RET  

GETMOV      STI R1, REGSAVE_1
            STI R2, REGSAVE_2
            STI R3, REGSAVE_3
            STI R4, REGSAVE_4
            STI R5, REGSAVE_5
            STI R6, REGSAVE_6
            STI R7, REGSAVE_7      
            GETC
            OUT
            LD R2, FORTYEIGHT_NEG
            ADD R1, R0, R2 ; Subtract 48 from ASCII input
            BRn ILLEGAL ; If result negative, mark Illegal
            ADD R1, R1, #-8 ; Subtract 8
            BRnz CONFIRM ; If input 0-8, wait for return
            ADD R1, R1, R2
            ADD R1, R1, #-9
            BRnp ILLEGAL ; If not q, mark illegal
            GETC
            OUT
            ADD R0, R0, #-10
            BRnp ILLEGAL
            ADD R0, R0, #9
            LDI R1, REGSAVE_1
            LDI R2, REGSAVE_2
            LDI R3, REGSAVE_3
            LDI R4, REGSAVE_4
            LDI R5, REGSAVE_5
            LDI R6, REGSAVE_6
            LDI R7, REGSAVE_7
            RET
ILLEGAL     GETC
            OUT
            ADD R0, R0, #-10
            BRnp ILLEGAL
            ADD R0, R0, #-1 ; Return -1 in R0
            LDI R1, REGSAVE_1
            LDI R2, REGSAVE_2
            LDI R3, REGSAVE_3
            LDI R4, REGSAVE_4
            LDI R5, REGSAVE_5
            LDI R6, REGSAVE_6
            LDI R7, REGSAVE_7
            RET
CONFIRM     ADD R1, R0, R2
            GETC
            OUT
            ADD R0, R0, #-10
            BRnp ILLEGAL
            ADD R0, R1, #0
            LDI R1, REGSAVE_1
            LDI R2, REGSAVE_2
            LDI R3, REGSAVE_3
            LDI R4, REGSAVE_4
            LDI R5, REGSAVE_5
            LDI R6, REGSAVE_6
            LDI R7, REGSAVE_7
            RET

TURN_X      LEA R0, PROMPT_X
            ADD R6, R7, #0
            PUTS
            AND R1, R1, #0
            ADD R1, R1, #1
            STI R1, PLAYER_NOW
            LD R3, IMG_X_DATA
            JMP R6

TURN_O      LEA R0, PROMPT_O
            ADD R6, R7, #0
            PUTS
            AND R1, R1, #0
            ADD R1, R1, #2
            STI R1, PLAYER_NOW
            LD R3, IMG_O_DATA
            JMP R6

PLAYER_NOW      .FILL x4002
CELL_CHECK      .FILL x4010
NUM_PIXELS      .FILL x3E00
PIXEL           .FILL xC000
TWENTY_NEG      .FILL xFFEC
TWENTY          .FILL x0014
THIRTY          .FILL x001E
FORTYEIGHT_NEG  .FILL xFFD0
NINETY          .FILL x005A
ONETWOEIGHT     .FILL x0080
WHITE           .FILL x7FFF
IMG_X_DATA      .FILL xA000
IMG_O_DATA      .FILL xA200
PROMPT_X        .STRINGZ "X move: "
PROMPT_O        .STRINGZ "O move: "
BLOCK_0         .FILL xC285
BLOCK_1         .FILL xC2A3
BLOCK_2         .FILL xC2C1
BLOCK_3         .FILL xD185
BLOCK_4         .FILL xD1A3
BLOCK_5         .FILL xD1C1
BLOCK_6         .FILL xE085
BLOCK_7         .FILL xE0A3
BLOCK_8         .FILL xE0C1
REGSAVE_0       .FILL x4020
REGSAVE_1       .FILL x4021
REGSAVE_2       .FILL x4022
REGSAVE_3       .FILL x4023
REGSAVE_4       .FILL x4024
REGSAVE_5       .FILL x4025
REGSAVE_6       .FILL x4026
REGSAVE_7       .FILL x4027

.END