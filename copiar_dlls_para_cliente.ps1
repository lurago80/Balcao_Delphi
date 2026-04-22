# Script para copiar DLLs XML necessárias para a máquina do cliente
# Este script resolve o erro "XmlNode não pode ser nulo"

Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  COPIAR DLLs XML PARA PENDRIVE/MÁQUINA DO CLIENTE" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Pasta de origem (sua máquina)
$pastaOrigem = "C:\Delphi\I9 Informatica\Balcao - G5\BalcaoNovoPedido"

# Pasta de destino (criar no desktop para facilitar)
$pastaDestino = "$env:USERPROFILE\Desktop\DLLs_Para_Cliente"

# Lista de DLLs necessárias para NFCe funcionar
$dllsNecessarias = @(
    # DLLs XML (principais)
    "msxml5.dll",
    "msxml5r.dll",
    "libxml2-2.dll",
    "libxslt-1.dll",
    "libxmlsec1.dll",
    "libxmlsec1-openssl.dll",
    
    # DLLs OpenSSL (criptografia)
    "libeay32.dll",
    "ssleay32.dll",
    "libcrypto-1_1.dll",
    "libssl-1_1.dll",
    
    # DLLs auxiliares
    "iconv.dll",
    "zlib1.dll",
    "libcharset-1.dll",
    "libiconv-2.dll",
    "libintl-8.dll",
    "libgcc_s_seh-1.dll",
    "libwinpthread-1.dll"
)

# Criar pasta de destino
if (-not (Test-Path $pastaDestino)) {
    New-Item -ItemType Directory -Path $pastaDestino -Force | Out-Null
    Write-Host "Pasta criada: $pastaDestino" -ForegroundColor Green
} else {
    Write-Host "Pasta já existe: $pastaDestino" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Copiando DLLs necessárias..." -ForegroundColor Yellow
Write-Host ""

$copiadas = 0
$naoEncontradas = 0

foreach ($dll in $dllsNecessarias) {
    $origem = Join-Path $pastaOrigem $dll
    $destino = Join-Path $pastaDestino $dll
    
    if (Test-Path $origem) {
        try {
            Copy-Item -Path $origem -Destination $destino -Force
            Write-Host "✓ $dll" -ForegroundColor Green
            $copiadas++
        } catch {
            Write-Host "✗ Erro ao copiar: $dll" -ForegroundColor Red
        }
    } else {
        Write-Host "⚠ Não encontrada: $dll" -ForegroundColor Yellow
        $naoEncontradas++
    }
}

Write-Host ""
Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  RESUMO" -ForegroundColor Cyan
Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "DLLs copiadas: $copiadas" -ForegroundColor Green
Write-Host "DLLs não encontradas: $naoEncontradas" -ForegroundColor Yellow
Write-Host ""
Write-Host "Pasta de destino: $pastaDestino" -ForegroundColor White
Write-Host ""

# Criar arquivo de instruções
$instrucoes = @"
════════════════════════════════════════════════════════════════
  INSTRUÇÕES PARA INSTALAR AS DLLs NA MÁQUINA DO CLIENTE
════════════════════════════════════════════════════════════════

PASSO 1: COPIAR DLLS
--------------------
Copie TODAS as DLLs desta pasta para:
C:\Delphi\I9 Informatica\Balcao - G5\BalcaoNovoPedido\

(Ou onde estiver instalado o sistema Balcão no cliente)


PASSO 2: INSTALAR VISUAL C++ REDISTRIBUTABLE
---------------------------------------------
Baixe e instale na máquina do cliente:
https://aka.ms/vs/17/release/vc_redist.x64.exe

Ou use o arquivo incluído nesta pasta (se disponível).


PASSO 3: VERIFICAR CERTIFICADO DIGITAL
---------------------------------------
Certifique-se de que o certificado digital está instalado
e acessível na máquina do cliente.


PASSO 4: TESTAR
---------------
1. Feche o sistema Balcão (se estiver aberto)
2. Abra novamente
3. Tente emitir uma NFCe de teste
4. O erro "XmlNode não pode ser nulo" deve estar resolvido


PROBLEMAS?
----------
Se o erro persistir, verifique:
- Se TODAS as DLLs foram copiadas
- Se o Visual C++ Redistributable foi instalado
- Se o certificado digital está OK
- Se o antivírus não está bloqueando as DLLs


Data: $(Get-Date -Format "dd/MM/yyyy HH:mm")
════════════════════════════════════════════════════════════════
"@

$instrucoes | Out-File -FilePath "$pastaDestino\LEIA-ME.txt" -Encoding UTF8

Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host "  PRÓXIMOS PASSOS" -ForegroundColor Green
Write-Host "════════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "1. Abra a pasta no desktop: DLLs_Para_Cliente" -ForegroundColor White
Write-Host "2. Copie para um pendrive" -ForegroundColor White
Write-Host "3. Leve até a máquina do cliente" -ForegroundColor White
Write-Host "4. Siga as instruções no arquivo LEIA-ME.txt" -ForegroundColor White
Write-Host ""
Write-Host "Abrindo pasta..." -ForegroundColor Yellow

# Abrir pasta no explorador
Start-Process explorer.exe $pastaDestino

Write-Host ""
Write-Host "Pressione qualquer tecla para sair..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')

