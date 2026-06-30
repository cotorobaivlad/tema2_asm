%include "../include/io.mac"

extern printf
global remove_numbers

section .data
	fmt db "%d", 10, 0

section .text

; function signature: 
; void remove_numbers(int *a, int n, int *target, int *ptr_len);

remove_numbers:
	;; DO NOT MODIFY
	push    ebp
	mov     ebp, esp
	pusha

	mov     esi, [ebp + 8] ; source array
	mov     ebx, [ebp + 12] ; n
	mov     edi, [ebp + 16] ; dest array
	mov     edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY
   
	;; Your code starts here
	xor ecx, ecx ; contorul meu pentru elemente din noul arrray
	xor eax, eax ; contor pentru array curent
	push edx
loop_vector:
	cmp eax, ebx ; daca contorul meu a ajuns la n
	je final
	mov edx, dword[esi+4*eax] ; salvam in edx elementul curent
	and edx, 1 ; testez daca are ultimul bit 1 => e numar impar
	jnz salt
	; test de putere de 2 => n&(n-1) == 0
	mov edx, dword[esi+4*eax] ;
	dec edx ; (n-1)
	and edx, dword[esi+4*eax] ; (n-1) & n
	jz salt ; e putere de 2 => nu adaugam in noul array
	; daca ajuns aici numarul numarul e par si nu e putere de 2
adaugare:
	mov edx, dword[esi+4*eax] ; elementul din array curent
	mov dword[edi+4*ecx], edx ; mut elementul in noul array
	inc ecx
salt:
	inc eax
	jmp loop_vector

final:
	pop edx
	mov [edx], ecx
	;; Your code ends here	
	;; DO NOT MODIFY

	
	popa
	leave
	ret
	
	;; DO NOT MODIFY
