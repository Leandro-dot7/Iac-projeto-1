# IaC - Projeto 1

Este repositório contém scripts de Infraestrutura como Código (IaC) para automação de tarefas administrativas em ambientes Linux.

## 🚀 Tecnologias Utilizadas
- **Shell Script (Bash)**
- **Linux (Comandos de administração de sistema)**

## 📂 Estrutura do Repositório
- `script_de_automaçao.sh`: Script criado para automatizar a criação de uma estrutura de diretórios base (`/publico`, `/adm`, `/sec`, `/ven`), criação de grupos de segurança, criação de usuários do sistema, definição de senhas temporárias e associação desses usuários aos grupos.
- `criar_user.sh`: Script semelhante focado especificamente na criação massiva de usuários no sistema e definição de suas políticas.

## 🛠️ Como executar
Como estes scripts alteram o sistema (criando usuários, grupos e pastas na raiz), você deve executá-los com privilégios de administrador (root).
1. Dê permissão de execução nos scripts:
   ```bash
   chmod +x *.sh
   ```
2. Execute o script desejado:
   ```bash
   sudo ./script_de_automaçao.sh
   ```

## ⚠️ Boas Práticas (A fazer)
- **Não versionar senhas**: Atualmente há senhas hardcoded de teste nos scripts. Em um ambiente produtivo, elas devem ser passadas por variáveis de ambiente ou geradas aleatoriamente.
- Melhorar tratamento de erros usando `set -e` no topo dos scripts, e verificar a existência prévia de usuários/grupos antes de rodar os comandos de criação.
- Adicionar um `.gitignore` para desconsiderar eventuais chaves de acesso caso se comece a usar comunicação remota SSH.
