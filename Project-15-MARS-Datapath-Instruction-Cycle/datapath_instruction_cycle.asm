.data
num1:       .word 12
num2:       .word 4
sum:        .word 0
diff:       .word 0
prod:       .word 0
quotient:   .word 0

msg_sum:      .asciiz "\nAddition (num1 + num2) = "
msg_diff:     .asciiz "\nSubtraction (num1 - num2) = "
msg_prod:     .asciiz "\nMultiplication (num1 * num2) = "
msg_quotient: .asciiz "\nDivision (num1 / num2) = "

.text
.globl main

main:
    # Load the two numbers into registers
    lw $t0, num1             # $t0 = num1
    lw $t1, num2             # $t1 = num2

    # 1. Addition
    add $t2, $t0, $t1        # $t2 = num1 + num2
    sw $t2, sum

    li $v0, 4                # Print string syscall
    la $a0, msg_sum
    syscall

    li $v0, 1                # Print integer syscall
    move $a0, $t2
    syscall

    # 2. Subtraction
    sub $t3, $t0, $t1        # $t3 = num1 - num2
    sw $t3, diff

    li $v0, 4
    la $a0, msg_diff
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    # 3. Multiplication
    mul $t4, $t0, $t1        # $t4 = num1 * num2
    sw $t4, prod

    li $v0, 4
    la $a0, msg_prod
    syscall

    li $v0, 1
    move $a0, $t4
    syscall

    # 4. Division
    div $t0, $t1             # $t0 / $t1
    mflo $t5                 # Read quotient from LO
    sw $t5, quotient

    li $v0, 4
    la $a0, msg_quotient
    syscall

    li $v0, 1
    move $a0, $t5
    syscall

    # Exit program
    li $v0, 10
    syscall
