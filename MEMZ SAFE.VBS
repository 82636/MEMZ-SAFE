' Configura o tempo de duracao (30 segundos)
Dim endTime
endTime = DateAdd("s", 30, Now)

Dim shell
Set shell = CreateObject("WScript.Shell")

' Loop principal que dura 30 segundos
Do While Now < endTime
    ' Move o mouse ou janela para dar o efeito de instabilidade
    shell.SendKeys "{TAB}" 
    
    ' Abre uma janelinha de erro vazia para "poluir" a interface
    ' A janela fecha quase instantaneamente para criar o efeito de glitch
    shell.Run "mshta vbscript:close(CreateObject(""WScript.Shell"").Popup(""GLITCH..."", 1, ""ERRO"", 0))"
    
    ' Pequena pausa para nao travar o processador
    WScript.Sleep 200
Loop

' Apos 30 segundos, o script termina sozinho
MsgBox "O sistema se estabilizou.", 0, "RETROS"