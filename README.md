# Termux Updater

Script em Bash para Termux que atualiza o sistema e instala pacotes essenciais por categoria, com menu interativo e animação em ASCII.

## Instalação

\`\`\`bash
pkg install git -y
git clone https://github.com/anjofatiado/termux-updater.git
cd termux-upd
chmod +x termux-upd.sh
\`\`\`

## Uso

\`\`\`bash
./termux-upd.sh
\`\`\`

Ao iniciar, o script roda `pkg update && pkg upgrade -y`, exibe uma animação e abre um menu com opções:

- Instalar tudo
- Categorias individuais (Básicos, Dev, Rede, Segurança, Multimídia, etc.)
- Instalar pacote específico
- Atualizar pip / npm / gem
- Limpar cache

## Categorias

- Básicos
- Desenvolvimento
- Rede
- Segurança / Pentest
- Multimídia
- Editores / Shells
- Utilitários CLI
- Monitoramento

## Licença

MIT
