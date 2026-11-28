& {
# Move as pastas de trabalho escolhidas para o Google Drive e cria um CLAUDE.md em cada uma.
# Seguro: copia primeiro, confere a quantidade de arquivos e so entao renomeia o original
# para "(antigo - pode apagar)". Nada e apagado.
$ErrorActionPreference = 'Stop'

# 1. Achar o Google Drive (Meu Drive / My Drive)
$drive = $null
foreach ($d in Get-PSDrive -PSProvider FileSystem) {
  foreach ($n in 'Meu Drive', 'My Drive') {
    $p = Join-Path $d.Root $n
    if (Test-Path $p) { $drive = $p; break }
  }
  if ($drive) { break }
}
if (-not $drive) {
  Write-Host "Google Drive nao encontrado. Abra o app Google Drive, faca login e rode de novo." -ForegroundColor Red
  return
}
Write-Host "Google Drive encontrado em: $drive" -ForegroundColor Green

# 2. Listar as pastas da Area de Trabalho e de Documentos
$origens = @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('MyDocuments')) | Select-Object -Unique
$pastas = @()
foreach ($o in $origens) {
  if (Test-Path $o) {
    $pastas += Get-ChildItem -Path $o -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -notlike '*(antigo - pode apagar)*' }
  }
}
if ($pastas.Count -eq 0) { Write-Host "Nenhuma pasta encontrada na Area de Trabalho ou em Documentos."; return }

Write-Host ""
for ($i = 0; $i -lt $pastas.Count; $i++) {
  $aviso = ''
  if (Test-Path (Join-Path $pastas[$i].FullName '.git')) { $aviso = '   [GIT - sera pulada]' }
  Write-Host ("{0,3}) {1}{2}" -f ($i + 1), $pastas[$i].FullName, $aviso)
}
Write-Host ""
$resp = Read-Host "Digite os numeros das pastas de trabalho, separados por virgula (ex: 1,3,5)"
$escolhidas = @()
foreach ($t in ($resp -split '[,; ]+' | Where-Object { $_ -match '^\d+$' })) {
  $n = [int]$t
  if ($n -ge 1 -and $n -le $pastas.Count) { $escolhidas += $pastas[$n - 1] }
}
if ($escolhidas.Count -eq 0) { Write-Host "Nenhuma pasta escolhida."; return }

$hoje = Get-Date -Format 'yyyy-MM-dd'
$utf8 = New-Object System.Text.UTF8Encoding $false

foreach ($p in $escolhidas) {
  $destino = Join-Path $drive $p.Name
  Write-Host ""
  Write-Host ">> $($p.Name)" -ForegroundColor Cyan

  if (Test-Path (Join-Path $p.FullName '.git')) { Write-Host "   Pulada: e um repositorio Git (ja sincroniza pelo GitHub)." -ForegroundColor Yellow; continue }
  if (Test-Path $destino) { Write-Host "   Pulada: ja existe uma pasta com esse nome no Drive." -ForegroundColor Yellow; continue }

  # 3. Copiar para o Drive
  robocopy $p.FullName $destino /E /COPY:DAT /R:2 /W:2 /NFL /NDL /NJH /NJS /NP | Out-Null
  if ($LASTEXITCODE -ge 8) { Write-Host "   ERRO ao copiar. O original continua intacto." -ForegroundColor Red; continue }
  $qOrig = @(Get-ChildItem $p.FullName -Recurse -File -Force -ErrorAction SilentlyContinue).Count
  $qDest = @(Get-ChildItem $destino -Recurse -File -Force -ErrorAction SilentlyContinue).Count
  if ($qDest -lt $qOrig) { Write-Host "   ATENCAO: copiou $qDest de $qOrig arquivos. O original continua intacto." -ForegroundColor Red; continue }
  Write-Host "   Copiada para o Drive: $qDest arquivos." -ForegroundColor Green

  # 4. Criar o CLAUDE.md (se ainda nao existir)
  $md = Join-Path $destino 'CLAUDE.md'
  if (-not (Test-Path $md)) {
    $itens = Get-ChildItem $destino -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'CLAUDE.md' } | Select-Object -First 40 | ForEach-Object {
      if ($_.PSIsContainer) { "- $($_.Name)/" } else { "- $($_.Name)" }
    }
    $lista = ($itens -join "`r`n")
    $texto = @"
# $($p.Name)

Este arquivo e lido automaticamente pelo Claude em toda sessao aberta nesta pasta,
em qualquer aparelho (PC, Mac). Ele e a memoria que viaja junto com os arquivos.

> PRIMEIRA SESSAO NESTA PASTA: leia os arquivos, preencha "Sobre este trabalho" e
> "Arquivos principais" com o que encontrar, e apague este aviso.

## Sobre este trabalho
- O que e: [preencher]
- Objetivo: [preencher]
- Links importantes (Canva, Drive, site, cliente): [preencher]

## Como trabalhar comigo
- Responda em portugues do Brasil, direto, sem enrolacao.
- Quando der para fazer, faca. Nao fique so explicando.
- Nunca invente dados. Se nao achar, diga que nao achou.

## Arquivos principais
$lista

## Regra de sincronizacao
- No fim de toda sessao em que algo foi feito, atualize "Onde paramos"
  (data, feito, pendente). Entrada mais recente no topo, maximo ~10 entradas.

## Onde paramos
- $hoje - Pasta movida para o Google Drive e CLAUDE.md criado. Pendente: preencher "Sobre este trabalho".
"@
    [System.IO.File]::WriteAllText($md, $texto, $utf8)
    Write-Host "   CLAUDE.md criado." -ForegroundColor Green
  } else {
    Write-Host "   CLAUDE.md ja existia, mantido." -ForegroundColor Yellow
  }

  # 5. Renomear o original (nada e apagado)
  try {
    Rename-Item -Path $p.FullName -NewName "$($p.Name) (antigo - pode apagar)"
    Write-Host "   Original renomeado para '$($p.Name) (antigo - pode apagar)'." -ForegroundColor Green
  } catch {
    Write-Host "   A copia no Drive esta ok, mas nao consegui renomear o original (algum arquivo aberto?). Feche os programas e renomeie a mao." -ForegroundColor Yellow
  }
}

Write-Host ""
Write-Host "PRONTO! Suas pastas estao em: $drive" -ForegroundColor Green
Write-Host "Confira se esta tudo la. Depois de uns dias, pode apagar as pastas '(antigo - pode apagar)'." -ForegroundColor Green
}
