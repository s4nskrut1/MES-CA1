ORG 0000H
MOV 40H,#12H
MOV 41H,#0FFH
MOV 42H,#34H
MOV 43H,#0FFH
MOV 44H,#56H
MOV 45H,#0FFH
MOV 46H,#78H
MOV 47H,#0FFH

MOV R0,#40H     
MOV R1,#40H     
MOV R2,#20H     

SCAN:
MOV A,@R0               
CJNE A,#0FFH,VALID      
SJMP SKIP               

VALID:
MOV @R1,A                
INC R1                   

SKIP:
INC R0                  
DJNZ R2,SCAN            
MOV A,#00H

FILL:
CJNE R1,#60H,STORE_ZERO 
SJMP DONE

STORE_ZERO:
MOV @R1,A
INC R1
SJMP FILL

DONE:
END
