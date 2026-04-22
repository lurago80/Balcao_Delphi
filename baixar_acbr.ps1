# Script para baixar ACBr do SourceForge
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  Baixando ACBr do SourceForge..." -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

$urlACBr = "https://sourceforge.net/projects/acbr/files/latest/download"
$destino = "$PSScriptRoot\ACBr.zip"

try {
    Write-Host "Baixando de: $urlACBr" -ForegroundColor Yellow
    Write-Host "Salvando em: $destino" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Aguarde... Isso pode levar alguns minutos..." -ForegroundColor Green
    
    Invoke-WebRequest -Uri $urlACBr -OutFile $destino -UseBasicParsing
    
    Write-Host ""
    Write-Host "Download concluído com sucesso!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Descompactando arquivo..." -ForegroundColor Yellow
    
    Expand-Archive -Path $destino -DestinationPath "$PSScriptRoot\ACBr" -Force
    
    Write-Host ""
    Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Green
    Write-Host "  SUCESSO!" -ForegroundColor Green
    Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Green
    Write-Host ""
    Write-Host "ACBr extraído em: $PSScriptRoot\ACBr" -ForegroundColor White
    Write-Host ""
    Write-Host "PRÓXIMOS PASSOS:" -ForegroundColor Cyan
    Write-Host "1. Abra o Delphi" -ForegroundColor White
    Write-Host "2. Abra o projeto: ACBr\Projetos\ACBrLib\NFe\ACBrLibNFe.dpr" -ForegroundColor White
    Write-Host "3. Configure para 64 bits (Project - Options - Target)" -ForegroundColor White
    Write-Host "4. Compile (Project - Build)" -ForegroundColor White
    Write-Host "5. Copie a DLL gerada para a pasta da aplicação" -ForegroundColor White
    Write-Host ""
    
    # Limpar arquivo ZIP
    Remove-Item $destino -Force
    
} catch {
    Write-Host ""
    Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Red
    Write-Host "  ERRO AO BAIXAR!" -ForegroundColor Red
    Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Red
    Write-Host ""
    Write-Host "Erro: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "SOLUÇÕES ALTERNATIVAS:" -ForegroundColor Yellow
    Write-Host "1. Baixe manualmente de: https://sourceforge.net/projects/acbr/" -ForegroundColor White
    Write-Host "2. Ou acesse: https://github.com/ProjetoACBr/ACBr" -ForegroundColor White
    Write-Host "3. Consulte o arquivo: SOLUCAO_DLL_ACBR.txt" -ForegroundColor White
    Write-Host ""
}

Write-Host ""
Write-Host "Pressione qualquer tecla para continuar..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')

