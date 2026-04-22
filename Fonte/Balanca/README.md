# Teste de Balança Toledo (Delphi VCL)

Aplicação desktop para validar conexão com balanças (incluindo Toledo 8217) em dois modos:

- **Serial bruto (WinAPI)**: sem dependência de ACBr.
- **ACBrBAL (opcional)**: para comparar comportamento com sua aplicação Delphi.
- **TComPort/CPort (opcional)**: alternativa por componente serial, sem ACBr.

## O que este teste faz

- Lista portas COM disponíveis no Windows.
- Permite configurar serial (`baud`, `data bits`, `parity`, `stop bits`).
- Conecta/desconecta da balança.
- Mostra log de tudo que chega (`RX`) e do que você envia (`TX`).
- Permite exportar o log em `.txt` (UTF-8) com um clique.
- Permite aplicar presets prontos de comunicação (Toledo, Filizola, Urano, Genérico).
- Gera relatório técnico resumido com configuração, resultado de diagnóstico e log.
- Extrai automaticamente um valor numérico de peso do texto recebido.
- Executa **Diagnóstico automático** para testar múltiplas combinações de serial e sugerir a melhor configuração.
- Executa **Teste rápido + autosave** (diagnóstico + salvamento automático de log/relatório).

## Presets de balança

Use `Preset` + `Aplicar preset` para carregar parâmetros comuns rapidamente.

Presets disponíveis:

- Toledo 8217
- Toledo legado
- Filizola
- Urano
- Genérico

Após aplicar, o app ajusta `baud`, `data bits`, `parity`, `stop bits`, comando e `CR/LF`.

## Como abrir no Delphi 11 Alexandria

1. Abra o arquivo `BalancaToledoTester.dpr` no Delphi.
2. Compile e execute (`F9`).
3. Selecione a porta COM correta da balança.
4. Configure serial conforme o manual da balança.
5. Clique em **Conectar**.
6. Teste com comando em `Comando` (por padrão: `P`) e opção `CR/LF`.

## Diagnóstico automático (novo)

Use o botão **Diagnóstico automático** para varrer parâmetros seriais e tentar leitura de peso.

O diagnóstico testa combinações de:

- Baud: `1200` até `115200`
- Data bits: `7` e `8`
- Paridade: `N`, `E`, `O`
- Stop bits: `1` e `2`

Para cada combinação ele:

1. Abre a COM
2. Envia o comando configurado na tela (ou `P` se estiver vazio)
3. Aguarda resposta
4. Registra no log se houve peso válido

Ao final, se encontrar leitura válida, preenche automaticamente os combos com a melhor configuração detectada.

## Exportar log

Clique em **Exportar log** para salvar o conteúdo atual do monitor em arquivo `.txt`.

Sugestão de uso:

- Rode os testes (serial e/ou ACBr)
- Exporte o log
- Envie o arquivo para suporte/técnico junto com o print da configuração da COM

## Copiar log

Clique em **Copiar log** para enviar o conteúdo inteiro do log para a área de transferência.

Uso rápido:

- Rode os testes
- Clique em **Copiar log**
- Cole direto no WhatsApp, Teams, e-mail ou chamado técnico

## Exportar relatório técnico

Clique em **Exportar relatório** para gerar um `.txt` com:

- Configuração serial atual
- Modo ativo atual (`Serial WinAPI`, `CPort`, `ACBr` ou `Nenhum`)
- Última leitura válida (modo, porta COM e data/hora)
- Preset selecionado
- Status de compilação do ACBr
- Resultado do último diagnóstico automático
- Log completo da sessão

## Teste rápido + autosave

Clique em **Teste rápido + autosave** para:

1. Executar o diagnóstico automático
2. Salvar automaticamente log e relatório

Arquivos são salvos em:

- `Documentos\BalancaTester`

Você também pode clicar em **Abrir pasta de autosave** para abrir essa pasta diretamente no Explorer.

## Teste com ACBrBAL (comparativo)

O projeto já inclui um painel de teste ACBr no formulário principal, mas ele é **compilado de forma opcional**.

### Habilitar ACBr no projeto

1. Abra **Project > Options > Building > Delphi Compiler > Conditional defines**.
2. Adicione o define: `HAS_ACBR`
3. Garanta que os fontes/pacotes ACBr estejam no `Library Path` do Delphi.
4. Recompile.

Com isso, os botões `ACBr Ativar`, `ACBr Ler Peso` e `ACBr Desativar` ficam ativos.

### Fluxo recomendado de comparação

1. Teste primeiro no modo **Serial bruto**.
2. Desconecte o serial bruto.
3. Ative o modo **ACBr** na mesma COM.
4. Compare resultados no log e no peso mostrado.

> Importante: não use os dois modos na mesma porta ao mesmo tempo.

## Teste com TComPort / CPort (comparativo)

O projeto também inclui painel de teste via `TComPort` (CPort), compilado opcionalmente.

### Habilitar CPort no projeto

1. Instale a biblioteca CPort no Delphi.
2. Abra **Project > Options > Building > Delphi Compiler > Conditional defines**.
3. Adicione o define: `HAS_CPORT`
4. Garanta o unit `CPort` no `Library Path`.
5. Recompile.

Com isso, os botões `CPort Ativar`, `CPort Ler Peso` e `CPort Desativar` ficam ativos.

### Fluxo recomendado

1. Teste no modo **Serial bruto**.
2. Desconecte serial bruto.
3. Teste no modo **CPort** na mesma COM.
4. Compare log e leitura de peso.

> Importante: o app bloqueia ativação simultânea de modos na mesma porta (Serial, ACBr e CPort).

## Diagnóstico de "porta em uso" (erro semelhante ao 31)

Quando a porta está ocupada, a mensagem de erro ao conectar normalmente vem do Windows (`CreateFile`), indicando acesso negado/compartilhamento.

Checklist:

- Fechar qualquer outro sistema que possa estar com a COM aberta (ERP, serviço, monitor serial, outro teste).
- Confirmar a COM no Gerenciador de Dispositivos.
- Se for conversor USB/serial, reconectar e conferir se a COM mudou.
- Testar com baud/paridade/stop bits corretos do equipamento.
- Executar o app como Administrador em ambientes com restrição de porta.

## Observações

- O parser de peso é genérico e tenta capturar o último número no retorno.
- Para protocolo específico da Toledo 8217, ajuste o comando (`P`, `S`, etc.) conforme o manual.
- Este projeto é um utilitário de diagnóstico para isolar problema de comunicação.
- No modo ACBr, o teste tenta ler propriedades comuns de peso (`Peso`, `UltimoPesoLido`, `StrPeso`) para maximizar compatibilidade entre versões.
