section .text

global _start
_start:

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; YOUR CODE HERE:

	; how to print a number
	mov al, [num1] ; put the number in AL (the lower 8 bits of EAX)
	call print_num ; do the subroutine to print the number

;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

exit:
	mov	eax, 1
	mov	ebx, 0
	int 0x80


print_num:
	mov cl, 10             ; put 10 into the lower 8 bits ECX
	mov esi, numstringend  ; put the address of numstringend (the first address not in numstring) into ESI
	sub esi, 1             ; point ESI to the last entry of numstring by subtracting 1 from it
	mov [esi], cl          ; put 10 in the memory location pointed to by ESI (10 is the ASCII for "\n")

print_num_loop:
	cmp al, 0              ; compare the lower 8 bits of EAX to 0 to find out if we need to calculate more digits or not
	jz print_rax_loop_done ; if it is ==, go to print_rax_loop_done
	mov ah, 0              ; div needs the high bits of AX which are called AH to be 0 
	div cl                 ; AL = AX / CL and AH = AX / CL (8 bit div always works on AX)

	sub esi, 1             ; move one address down to point ESI one character to the left
	add ah, 48             ; ASCII 0 is 48, ASCII 1 is 49, etc... add 48 to the remainder to get the ASCII code point
	mov [esi], ah          ; put that ASCII code point where ESI is pointing (DL is the lower 8 bits of EDX)

	jmp print_num_loop     ; try the loop again

print_rax_loop_done:
	mov	eax, 4             ; set up for syscall
	mov	ebx, 1             ; setup for syscall
	mov ecx, esi
	mov	edx, numstringend  ; need this to do some math to find out the length of the string
	                       ; ESI is the front of the number and the start of the string,
	sub edx, esi           ; end of the string - ESI is the length of the string
	int 0x80
	ret                    ; go back to wherever call print_rax was

section .bss

numstring:    ; print_num needs this
	resb 4    ; print_num needs this
numstringend: ; print_num needs this

output:
	resb 1

section .data

num1:
	db	51
num2:
	db	85
