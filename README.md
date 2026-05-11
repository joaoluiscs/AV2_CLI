# Agenda CLI

Projeto desenvolvido em Elixir utilizando programação funcional para gerenciamento de contatos via terminal.

## Objetivo

O sistema permite realizar operações de cadastro, listagem, busca, edição e remoção de contatos através de uma interface CLI (Command Line Interface).

Os dados são persistidos em um arquivo JSON utilizando a biblioteca Jason.

# Tecnologias Utilizadas

* Elixir
* Mix
* Jason (JSON)

# Conceitos de Programação Funcional Utilizados

* Imutabilidade
* Recursão de cauda
* Pattern Matching
* Pipe Operator (`|>`)
* Enum
* Organização modular
* Persistência em JSON

# Estrutura do Projeto

```text
lib/
├── agenda_cli.ex
├── contacts.ex
└── store.ex
```

# Responsabilidade dos Módulos

## AgendaCli

Responsável pelo:

* loop principal;
* leitura dos comandos;
* parsing de comandos e flags.

## AgendaCli.Contacts

Responsável pelas operações da agenda:

* add
* list
* show
* search
* edit
* delete

## AgendaCli.Store

Responsável pela persistência dos dados:

* leitura do arquivo JSON;
* escrita do arquivo JSON.

# Pré-requisitos

Antes de executar o projeto, é necessário ter instalado:

* Elixir
* Erlang/OTP
* Git

# Instalação

## 1. Clonar o repositório

```bash
git clone LINK_DO_REPOSITORIO
```

## 2. Entrar na pasta do projeto

```bash
cd agenda_cli
```

## 3. Instalar dependências

```bash
mix deps.get
```

## 4. Compilar o projeto

```bash
mix compile
```

# Executando o Projeto

```bash
mix run -e "AgendaCli.main"
```

# Comandos Disponíveis

## Adicionar contato

```bash
add --name Ana Lima --company Acme Ltda --phone 85999999999 --email ana@gmail.com
```

## Listar contatos

```bash
list
```

## Mostrar contato por ID

```bash
show 123
```

# Buscar contatos

## Buscar por nome

```bash
search --name ana
```

## Buscar por telefone

```bash
search --phone 85
```

## Buscar por email

```bash
search --email gmail
```

A busca é:

* parcial;
* case-insensitive.

# Editar contato

## Alterar telefone

```bash
edit 123 --phone 85888888888
```

## Alterar email

```bash
edit 123 --email novoemail@gmail.com
```

## Alterar nome e empresa

```bash
edit 123 --name Ana Silva --company Nova Empresa
```

# Remover contato

```bash
del 123
```

# Encerrar aplicação

```bash
exit
```

# Persistência de Dados

Os contatos são armazenados automaticamente no arquivo:

```text
contacts.json
```

O arquivo é atualizado após as operações:

* add
* edit
* del

# Requisitos Técnicos Utilizados

O projeto foi desenvolvido seguindo os requisitos solicitados:

* criação utilizando Mix;
* execução via `mix run`;
* uso da biblioteca Jason;
* loop principal com recursão;
* parsing utilizando pattern matching;
* persistência em JSON;
* separação modular de responsabilidades;
* ausência de variáveis globais e estado mutável.