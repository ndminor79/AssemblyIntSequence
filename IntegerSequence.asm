#Nicholas Minor

#ndminor

#This is a program that reads in a sequence of user inputs until there is a non-positive input. The program then
#prints out the minimum value, maximum value, even count, odd count, and the square of sums for the integers entered.

#------------------------------------------------------------------------------------------------------------------------------------------------------------

li $s0, 0 #Instantiate $s0           $s0 = Minumim
li $s1, 0 #Instantiate $s1           $s1 = Maximum
li $s2, 0 #Instantiate $s2           $s2 = Even Count
li $s3, 0 #Instantiate $s3           $s3 = Odd Count   
li $s4, 0 #Instantiate $s4           $s4 = Sum of squares
li $t8, 2 #Instantiate $t0           $t0 = Used to find even or odd
li $t9, 1 #Instantiate $t1           $t1 = Used to find even or odd



li $v0, 5 #read initial integer
syscall

bltz $v0, done #if first entered value is less than zero, move to done

move $s0, $v0  #set initial minimum
move $s1, $v0  #set initial maximum

div $v0, $t8 #divide initial number by 2
mfhi $t1 #set $t1 to remainder

beq $t1, $t9, odd #branch to odd if initial number is odd
addi $s2, $s2, 1 #increment even counter if initial number not not odd
b even #skip odd increment

odd:
addi $s3, $s3, 1#increment odd counter if initial number is odd

even:

mult $v0, $v0 #square initial number
mflo $t1 #set $t1 to square
add $s4, $s4, $t1 #add square to sum of squares

readloop:

li $v0, 5 #read in integer
syscall

bltz $v0, print #if entered value is less than zero, move to print

blt $v0, $s0, ifLessThanMin #if number is less than saved minumum
bgt $v0, $s1, ifGreaterThanMax #if number is greater than saved maximum
bgt $v0, $s0, skip #if number is not less than min
blt $v0, $s1, skip #if number is not greater than max

ifLessThanMin:
move $s0, $v0 #set new min
b skip

ifGreaterThanMax:
move $s1, $v0 #set new max
b skip

skip:


div $v0, $t8 #divide number by 2
mfhi $t1 #set $t1 to remainder

beq $t1, $t9, odd2 #branch to odd2 if number is odd
addi $s2, $s2, 1 #increment even counter if number not odd
b even2 #skip odd increment

odd2:
addi $s3, $s3, 1#increment odd counter if initial number is odd

even2:

mult $v0, $v0 #square number
mflo $t1 #set $t1 to square
add $s4, $s4, $t1 #add square to sum of squares

b readloop #repeat read if integer is positive

print:

move $a0, $s0		#print min
li $v0, 1
syscall

li $v0, 11		#line feed
li $a0, 10
syscall

move $a0, $s1		#print max
li $v0, 1
syscall

li $v0, 11		#line feed
li $a0, 10
syscall

move $a0, $s2		#print evens
li $v0, 1
syscall

li $v0, 11		#line feed
li $a0, 10
syscall

move $a0, $s3		#print odds
li $v0, 1
syscall

li $v0, 11		#line feed
li $a0, 10
syscall

move $a0, $s4		#print sum of squares
li $v0, 1
syscall


done:
