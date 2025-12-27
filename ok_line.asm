; this program reads text from the standard input
; stream until end-of-file and prints ok in
; response to each line entered by the user

global _start

section .data
msg         db      "OK", 10
msg_len     equ     $-msg

section .bss
char        resb    1
char_len    equ     $-char

section .text
_start:
mainlp:
    mov     eax, 3          ; read call
    mov     ebx, 0          ; standard input
    mov     ecx, char
    mov     edx, char_len
    int     80h

    cmp     eax, 1          ; we check the input
    jne     qmainlp         ;  result for error and EOF

    mov     al, [char]

	cmp     al, 10          ; new line check
	je      print_ok

	jmp     mainlp

print_ok:
    mov     eax, 4          ; write call
    mov     ebx, 1          ; standard output
    mov     ecx, msg
    mov     edx, msg_len
    int     80h

	jmp	mainlp

qmainlp:
    mov     eax, 1          ; _exit call
    mov     ebx, 0          ; seccess code
    int     80h
