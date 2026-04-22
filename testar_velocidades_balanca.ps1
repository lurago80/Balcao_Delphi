# Teste de velocidades para balança Toledo
Write-Host "======================================" -ForegroundColor Cyan
Write-Host " TESTE DE VELOCIDADES - BALANÇA TOLEDO" -ForegroundColor Cyan  
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

$velocidades = @(2400, 4800, 9600, 19200)
$porta = "COM5"
$sucesso = @()
$falhas = @()

Write-Host "Testando porta: $porta" -ForegroundColor Yellow
Write-Host ""

foreach ($baud in $velocidades) {
    Write-Host ">>> Testando $baud bps..." -ForegroundColor Cyan
    
    try {
        $serialPort = New-Object System.IO.Ports.SerialPort $porta, $baud, "None", 8, "One"
        $serialPort.Handshake = [System.IO.Ports.Handshake]::None
        $serialPort.ReadTimeout = 1000
        $serialPort.WriteTimeout = 1000
        $serialPort.DtrEnable = $true
        $serialPort.RtsEnable = $true
        
        $serialPort.Open()
        
        if ($serialPort.IsOpen) {
            Write-Host "    ✓ Porta abriu com $baud bps" -ForegroundColor Green
            
            # Tenta enviar comando de leitura Toledo (0x05 = ENQ)
            try {
                $serialPort.Write([byte]0x05, 0, 1)
                Start-Sleep -Milliseconds 500
                
                if ($serialPort.BytesToRead -gt 0) {
                    $resposta = $serialPort.ReadExisting()
                    Write-Host "    ✓✓ BALANÇA RESPONDEU! ($($serialPort.BytesToRead) bytes)" -ForegroundColor Green
                    Write-Host "    Resposta: $($resposta -replace '[^ -~]', '.')" -ForegroundColor Gray
                    $sucesso += "$baud bps - RESPONDEU"
                }
                else {
                    Write-Host "    ⚠ Sem resposta da balança" -ForegroundColor Yellow
                    $sucesso += "$baud bps - porta OK, sem resposta"
                }
            }
            catch {
                Write-Host "    ⚠ Erro ao enviar/ler: $($_.Exception.Message)" -ForegroundColor Yellow
                $sucesso += "$baud bps - porta OK"
            }
            
            $serialPort.Close()
        }
    }
    catch {
        Write-Host "    ✗ ERRO: $($_.Exception.Message)" -ForegroundColor Red
        $falhas += "$baud bps - $($_.Exception.Message)"
    }
    
    Write-Host ""
    Start-Sleep -Milliseconds 200
}

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "RESULTADO FINAL" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

if ($sucesso.Count -gt 0) {
    Write-Host ""
    Write-Host "VELOCIDADES QUE FUNCIONARAM:" -ForegroundColor Green
    foreach ($s in $sucesso) {
        Write-Host "  ✓ $s" -ForegroundColor Green
    }
}

if ($falhas.Count -gt 0) {
    Write-Host ""
    Write-Host "VELOCIDADES QUE FALHARAM:" -ForegroundColor Red
    foreach ($f in $falhas) {
        Write-Host "  ✗ $f" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "RECOMENDAÇÃO:" -ForegroundColor Yellow

$velocidadesOK = $sucesso | Where-Object { $_ -notlike "*sem resposta*" }

if ($velocidadesOK.Count -gt 0) {
    Write-Host "Use a velocidade que a balança RESPONDEU:" -ForegroundColor White
    foreach ($v in $velocidadesOK) {
        $bps = ($v -split ' ')[0]
        $velbal = switch ($bps) {
            "2400" { "0" }
            "4800" { "1" }
            "9600" { "2" }
            "19200" { "3" }
        }
        Write-Host "  >> $bps bps -> Configure VELBAL=$velbal no LOCKED.INI" -ForegroundColor Cyan
    }
}
elseif ($sucesso.Count -gt 0) {
    Write-Host "Porta abre mas balança não responde." -ForegroundColor Yellow
    Write-Host "Possíveis causas:" -ForegroundColor White
    Write-Host "  1. Balança desligada" -ForegroundColor Gray
    Write-Host "  2. Modelo de balança incorreto (pode não ser Toledo)" -ForegroundColor Gray
    Write-Host "  3. Cabo com defeito" -ForegroundColor Gray
    Write-Host "  4. Balança configurada para outro protocolo" -ForegroundColor Gray
}
else {
    Write-Host "Nenhuma velocidade funcionou - problema no driver ou cabo." -ForegroundColor Red
}

Write-Host ""
Write-Host "Pressione qualquer tecla para sair..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
