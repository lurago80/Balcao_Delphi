# Script para diagnosticar portas COM disponíveis
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "DIAGNÓSTICO DE PORTAS COM" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Lista portas COM disponíveis no sistema
Write-Host "1. PORTAS COM REGISTRADAS NO SISTEMA:" -ForegroundColor Yellow
Write-Host ""
try {
    $portas = Get-WmiObject Win32_SerialPort | Select-Object DeviceID, Name, Description
    if ($portas) {
        $portas | ForEach-Object {
            Write-Host "  $($_.DeviceID)" -ForegroundColor Green -NoNewline
            Write-Host " - $($_.Name)"
            Write-Host "    Descrição: $($_.Description)" -ForegroundColor Gray
        }
    } else {
        Write-Host "  NENHUMA PORTA COM ENCONTRADA!" -ForegroundColor Red
        Write-Host "  Isso significa que o driver não está instalado corretamente." -ForegroundColor Red
    }
} catch {
    Write-Host "  Erro ao listar portas: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 2. Verifica drivers CH340/CH341 (usados em conversores USB-Serial baratos)
Write-Host "2. DRIVERS CH340/CH341:" -ForegroundColor Yellow
Write-Host ""
try {
    $drivers = Get-WmiObject Win32_PnPSignedDriver | Where-Object {$_.DeviceName -like "*CH340*" -or $_.DeviceName -like "*CH341*"}
    if ($drivers) {
        $drivers | ForEach-Object {
            Write-Host "  Encontrado: $($_.DeviceName)" -ForegroundColor Green
            Write-Host "    Versão: $($_.DriverVersion)" -ForegroundColor Gray
            Write-Host "    Data: $($_.DriverDate)" -ForegroundColor Gray
        }
    } else {
        Write-Host "  Driver CH340/CH341 não encontrado" -ForegroundColor Yellow
        Write-Host "  Se sua balança usa conversor USB-Serial, instale o driver CH340" -ForegroundColor Yellow
    }
} catch {
    Write-Host "  Erro ao verificar drivers: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 3. Testa abertura das portas COM1 até COM8
Write-Host "3. TESTE DE ABERTURA DAS PORTAS:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  Testando quais portas podem ser abertas..." -ForegroundColor Gray
Write-Host ""

$portasFuncionando = @()
for ($i = 1; $i -le 8; $i++) {
    $portName = "COM$i"
    try {
        $port = New-Object System.IO.Ports.SerialPort($portName, 2400, 'None', 8, 'One')
        $port.Open()
        $port.Close()
        Write-Host "  $portName" -ForegroundColor Green -NoNewline
        Write-Host " - OK (pode ser aberta)" -ForegroundColor Green
        $portasFuncionando += $portName
    } catch {
        $errorMsg = $_.Exception.Message
        if ($errorMsg -like "*não existe*" -or $errorMsg -like "*does not exist*") {
            Write-Host "  $portName" -ForegroundColor Gray -NoNewline
            Write-Host " - Não existe" -ForegroundColor Gray
        } elseif ($errorMsg -like "*negado*" -or $errorMsg -like "*denied*" -or $errorMsg -like "*being used*") {
            Write-Host "  $portName" -ForegroundColor Yellow -NoNewline
            Write-Host " - Em uso por outro programa" -ForegroundColor Yellow
        } else {
            Write-Host "  $portName" -ForegroundColor Red -NoNewline
            Write-Host " - Erro: $errorMsg" -ForegroundColor Red
        }
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 4. Resumo
Write-Host "4. RESUMO E RECOMENDAÇÕES:" -ForegroundColor Yellow
Write-Host ""

if ($portasFuncionando.Count -gt 0) {
    Write-Host "  Portas disponíveis para uso:" -ForegroundColor Green
    $portasFuncionando | ForEach-Object {
        Write-Host "    - $_" -ForegroundColor Green
    }
    Write-Host ""
    Write-Host "  RECOMENDAÇÃO:" -ForegroundColor Cyan
    Write-Host "  Configure o LOCKED.INI para usar uma das portas acima:" -ForegroundColor Cyan
    Write-Host ""
    $portasFuncionando | ForEach-Object {
        $numPorta = $_.Substring(3) # Pega o número (COM3 -> 3)
        $porbal = [int]$numPorta - 1  # PORBAL: 0=COM1, 1=COM2, 2=COM3...
        Write-Host "    Para $_: PORBAL=$porbal" -ForegroundColor White
    }
} else {
    Write-Host "  NENHUMA PORTA DISPONÍVEL!" -ForegroundColor Red
    Write-Host ""
    Write-Host "  POSSÍVEIS CAUSAS:" -ForegroundColor Yellow
    Write-Host "  1. Driver do conversor USB-Serial não está instalado" -ForegroundColor White
    Write-Host "  2. Cabo USB não está conectado" -ForegroundColor White
    Write-Host "  3. Conversor USB-Serial com defeito" -ForegroundColor White
    Write-Host "  4. Porta sendo usada por outro programa" -ForegroundColor White
    Write-Host ""
    Write-Host "  SOLUÇÕES:" -ForegroundColor Yellow
    Write-Host "  1. Instale o driver CH340 (baixe do site do fabricante)" -ForegroundColor White
    Write-Host "  2. Reconecte o cabo USB em outra porta" -ForegroundColor White
    Write-Host "  3. Reinicie o computador" -ForegroundColor White
    Write-Host "  4. Feche outros programas que possam usar a porta" -ForegroundColor White
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Pressione qualquer tecla para sair..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
