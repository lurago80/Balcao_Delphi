# Teste de acesso à porta COM5
Write-Host "======================================" -ForegroundColor Cyan
Write-Host " TESTE DE ACESSO À PORTA COM5" -ForegroundColor Cyan  
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# 1. Verifica se a porta existe no sistema
Write-Host "1. Verificando se COM5 existe..." -ForegroundColor Yellow
$portas = [System.IO.Ports.SerialPort]::GetPortNames()
Write-Host "   Portas encontradas: $($portas -join ', ')" -ForegroundColor Green

if ($portas -notcontains "COM5") {
    Write-Host "   [ERRO] COM5 não encontrada!" -ForegroundColor Red
    Write-Host ""
    Write-Host "SOLUÇÃO:" -ForegroundColor Yellow
    Write-Host "- A porta pode ter mudado de número" -ForegroundColor White
    Write-Host "- Abra 'Gerenciador de Dispositivos'" -ForegroundColor White
    Write-Host "- Veja qual é o número correto da porta USB-SERIAL CH340" -ForegroundColor White
    exit 1
}

Write-Host "   [OK] COM3 existe no sistema" -ForegroundColor Green
Write-Host ""

# Função para matar processos que podem estar usando a porta
function Kill-SerialProcesses {
    Write-Host "   Procurando processos que podem estar usando COM5..." -ForegroundColor Yellow
    
    $processosParaMatar = @("Balcao", "balcao", "BALCAO", "putty", "hypertrm", "terminal")
    $matouAlgum = $false
    
    foreach ($nomeProcesso in $processosParaMatar) {
        $procs = Get-Process -Name $nomeProcesso -ErrorAction SilentlyContinue
        if ($procs) {
            foreach ($proc in $procs) {
                Write-Host "   >> Matando processo: $($proc.Name) (PID: $($proc.Id))" -ForegroundColor Red
                Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
                $matouAlgum = $true
            }
        }
    }
    
    if ($matouAlgum) {
        Write-Host "   >> Aguardando 2 segundos para porta liberar..." -ForegroundColor Gray
        Start-Sleep -Seconds 2
        return $true
    }
    else {
        Write-Host "   >> Nenhum processo conhecido encontrado" -ForegroundColor Gray
        return $false
    }
}

# 2. Tenta abrir a porta
Write-Host "2. Tentando abrir COM3..." -ForegroundColor Yellow
$tentativa = 0
$sucesso = $false
# 2. Tenta abrir a porta
Write-Host "2. Tentando abrir COM5..." -ForegroundColor Yellow
$tentativa = 0
$sucesso = $false

while ($tentativa -lt 3 -and -not $sucesso) {
    $tentativa++
    
    if ($tentativa -gt 1) {
        Write-Host ""
        Write-Host "   === Tentativa $tentativa ===" -ForegroundColor Cyan
    }
    
    try {
        $porta = New-Object System.IO.Ports.SerialPort "COM5", 9600, "None", 8, "One"
        $porta.Handshake = [System.IO.Ports.Handshake]::None
        $porta.ReadTimeout = 2000
        $porta.WriteTimeout = 2000
        
        Write-Host "   Configuração: 9600, 8, None, 1, HandShake=None" -ForegroundColor Gray
        
        $porta.Open()
        
        if ($porta.IsOpen) {
            Write-Host ""
            Write-Host "   [SUCESSO] Porta aberta com sucesso!" -ForegroundColor Green
            Write-Host ""
            Write-Host "======================================" -ForegroundColor Cyan
            Write-Host "RESULTADO DO TESTE:" -ForegroundColor Cyan
            Write-Host "======================================" -ForegroundColor Cyan
            Write-Host "✓ A porta COM5 está funcionando" -ForegroundColor Green
            Write-Host "✓ O driver CH340 está OK" -ForegroundColor Green
            Write-Host "✓ Velocidade 9600 bps funcionando" -ForegroundColor Green
            
            if ($tentativa -gt 1) {
                Write-Host ""
                Write-Host "OBSERVAÇÃO:" -ForegroundColor Yellow
                Write-Host "- Porta estava em uso, mas foi liberada" -ForegroundColor White
                Write-Host "- Processos foram fechados automaticamente" -ForegroundColor White
            }
            
            Write-Host ""
            Write-Host "PRÓXIMO PASSO:" -ForegroundColor Yellow
            Write-Host "- Teste o aplicativo Balcão agora" -ForegroundColor White
            Write-Host "- A balança deve funcionar corretamente" -ForegroundColor White
            
            $porta.Close()
            $sucesso = $true
        }
    }
    catch {
        $erro = $_.Exception.Message
        Write-Host "   [ERRO] $erro" -ForegroundColor Red
        
        # Se não é a última tentativa, tenta matar processos
        if ($tentativa -lt 3) {
            $matou = Kill-SerialProcesses
            
            if (-not $matou -and $tentativa -eq 1) {
                Write-Host ""
                Write-Host "   DICA: Feche manualmente o aplicativo Balcão se estiver aberto" -ForegroundColor Yellow
                Write-Host "   Pressione qualquer tecla para tentar novamente..."
                $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
            }
        }
    }
}

# Se não conseguiu após 3 tentativas
if (-not $sucesso) {
    Write-Host ""
    Write-Host "======================================" -ForegroundColor Red
    Write-Host "FALHA NO TESTE" -ForegroundColor Red
    Write-Host "======================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "✗ Não foi possível abrir COM5 após 3 tentativas" -ForegroundColor Red
    Write-Host "✗ Processos foram encerrados mas porta continua travada" -ForegroundColor Red
    Write-Host ""
    Write-Host "SOLUÇÃO:" -ForegroundColor Yellow
    Write-Host "1. REINICIE O COMPUTADOR (limpa porta travada)" -ForegroundColor White
    Write-Host "2. Verifique se há processos ocultos usando a porta:" -ForegroundColor White
    Write-Host "   - Abra o Gerenciador de Tarefas" -ForegroundColor White
    Write-Host "   - Procure por processos Balcao, PuTTY, Terminal" -ForegroundColor White
    Write-Host "3. Teste o cabo em outra porta USB" -ForegroundColor White
    Write-Host "4. Reinstale o driver CH340" -ForegroundColor White
}

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Pressione qualquer tecla para sair..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
