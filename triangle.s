 .data
 prompt_n: .asciz "Enter height of triangle: "
 star: .asciz "*"
 space: .asciz " "
 newline: .asciz "\n"
 
 .text
 .globl main
 
 main:
     #prompt
     la a0, prompt_n
     li a7, 4
     ecall
     
     #read n
     li a7, 5
     ecall
     mv t0, a0 #n
     li t1, 1 #i = 1
     
 outer_loop:
     bgt t1, t0, triangle_done 
     
     
     mv t2, t0
     sub t2,t2,t1
 space_loop:
     ble t2, x0, star_start
     la a0, space
     li a7, 4
     ecall
     addi t2,t2,-1
     j space_loop
 
 star_start:
     slli t3, t1,1
     addi t3,t3,-1
 star_loop:
     ble t3, x0, line_done
     la a0, star
     li a7, 4
     ecall
     addi t3,t3, -1
     j star_loop
     
 line_done:
     la a0, newline
     li a7, 4
     ecall
     
     addi t1, t1, 1
     j outer_loop
     
 triangle_done:
     li a7, 10
     ecall