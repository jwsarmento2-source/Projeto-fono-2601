# Script de Configuração e Publicação no GitHub
# Este script inicializa o Git, faz o commit inicial e conecta ao repositório remoto.

Write-Host "--- Iniciando Configuração do Git ---" -ForegroundColor Cyan

# Verifica se o Git está instalado
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "[ERRO] Git não encontrado no PATH. Por favor, instale o Git antes de continuar." -ForegroundColor Red
    exit
}

# Inicializa o repositório se não existir
if (!(Test-Path .git)) {
    git init
    Write-Host "Repositório Git inicializado." -ForegroundColor Green
}

# Adiciona todos os arquivos (respeitando o .gitignore)
git add .

# Realiza o commit inicial
git commit -m "Initial commit: Projeto Fonoaudiologia pronto para produção"

# Configura o branch principal para 'main'
git branch -M main

# Adiciona o repositório remoto
$remoteUrl = "https://github.com/jwsarmento2-source/Projeto-fono-2601.git"
if (git remote) {
    git remote set-url origin $remoteUrl
} else {
    git remote add origin $remoteUrl
}

Write-Host "Conectado ao repositório remoto: $remoteUrl" -ForegroundColor Green

# Instrução final
Write-Host "`n--- TUDO PRONTO ---" -ForegroundColor Cyan
Write-Host "Para enviar os arquivos para o GitHub, execute o comando abaixo:" -ForegroundColor Yellow
Write-Host "git push -u origin main" -ForegroundColor White
