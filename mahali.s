 .data
 prompt_likhomo: .asciz "Enter number of cows: "
 msg_mahali: .asciz "Not enough for dowry\n"
 msg_small: .asciz "small herd\n"
 msg_wealthy: .asciz "wealthy cattle owner\n"
 
 .text
 .globl main
 
 main:
     #prompt
     li a7, 4
     la a0, prompt_likhomo
     ecall
     
     #read integer
     li a7, 4
     ecall
     mv t0, a0 #cattle count
     
     li t1, 8
     blt t0, t1, mahali
     
     li t1, 50
     blt t0, t1, small
     
 wealthy:
     li a7, 4
     la a0, msg_wealthy
     ecall
     j endprog
     
 small:
     li a7, 4
     la a0, msg_small
     ecall
     j endprog
     
 mahali:
     li a7, 4
     la a0, msg_mahali
     ecall
     
 endprog:
     li a7, 10
     ecall
     