 .data
 prompt_day: .asciz "Enter a number in the range 1 to 7: "
 days:    .asciz "Monday\0Tuesday\0Wednesday\0Thursday\0Friday\0Saturday\0Sunday"
 error_day:    .asciz "Error: invalid day of the week input\n"
 
 .text
 .globl main
 
 main:
     #prompt
     li a7, 4
     la a0, prompt_day
     ecall
     
     #read int
     li a7, 4
     ecall
     mv t0, a0 #input
     
     li t1, 1
     blt t0, t1, invalid
     li t1, 7
     bgt t0, t1, invalid
     
     #compute index
     addi t0, t0, -1
     la t2, days
     li t3, 0
     
 find_loop:
     beq t3, t0, print_day
     
 skip_chars:
     lb t4, 0(t2)
     beqz t4, next_str
     addi t2, t2, 1
     j skip_chars
     
 next_str:
     addi t2, t2, 1
     addi t3, t3, 1
     j find_loop
     
 print_day:
     li a7, 4
     mv a0, t2
     ecall
     j endprog
     
 invalid:
     li a7, 4
     la a0, error_day
     ecall
     
 endprog:
     li a7, 10
     ecall
     