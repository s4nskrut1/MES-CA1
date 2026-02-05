ORG 0000H
MOV 50H, #09H
MOV 51H, #03H     
  
MOV A, 50H      
MOV R0, A       
MOV A, 51H      
MOV R1, A      

COMPARE:
        MOV A, R0
        JZ CHECK_B     

        MOV A, R1
        JZ A_GREATER   
        DEC R0         
        DEC R1         
        SJMP COMPARE

CHECK_B:
        MOV A, R1
        JZ EQUAL        
        SJMP B_GREATER 

A_GREATER:
        MOV A, #01H
        SJMP DONE

B_GREATER:
        MOV A, #0FFH
        SJMP DONE

EQUAL:
        MOV A, #00H
DONE:
	SJMP DONE
END
