 .data
 prompt:    .asciz "ENTER QUANTITY OF GRAINS in litres: "
 result_msg1:    .asciz "\n Makopokopo (20l) full bucketts: "
 result_msg2:    .asciz "\n Remianing litres: "
 
 .text
 .globl main
 main:
     #display 
     lui a0, %hi(prompt)
     addi a0, a0, %lo(prompt)
     li a7, 4
     ecall
     
     #read input
     li a7, 4
     ecall
     mv t0, a0
     
     #divide by 20
     li t1, 20
     div t2, t0, t1
     rem t3, t0, t1
     
     #print full litres
     la  a0, result_msg1
     li a7, 4
     ecall
     mv a0, t2
     li a7, 1
     ecall
     
     la a0, result_msg2
     li a7, 4
     ecall
     
     mv a0,t3
     li a7, 10
     ecall
     