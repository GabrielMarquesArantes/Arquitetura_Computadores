.code

lda n2
not
add #01h
add n1
jn CASO2

CASO1:	lda n1
sta X
lda n2
sta M
jmp MULTIPLICAR

CASO2:	lda n1
sta M
lda n2
sta X
jmp MULTIPLICAR

MULTIPLICAR:	lda M 
jz FIM 
add #0ffh
sta M
lda resultado 
add X
sta resultado 
jmp MULTIPLICAR
FIM:	hlt

.endcode


.data

n1:	db	#3
n2:	db	#1Ah
M:	db	#0
X:	db	#0 
resultado:	db 	#0000

.enddata

