Sistema de Controle de Abastecimento (Posto ABC)

Projeto desenvolvido como Teste Técnico para a vaga de Desenvolvedor Delphi.
O sistema consiste em uma aplicação para gerenciamento de abastecimentos, focado em boas práticas de codificação, validação de regras de negócio e relatórios.

* **Linguagem:** Delphi (Compatível com versões 11/12 Community).
* **Banco de Dados:** Firebird (Utilizando componentes **FireDAC**).
* **Relatórios:** Fortes Report Community.
* **Controle de Versão:** Git / GitHub.

##Arquitetura e Decisões Técnicas
O projeto foi estruturado buscando a separação de responsabilidades:
* **Camada de Modelo (Classes):** As regras de negócio (como cálculo de imposto e propriedades do abastecimento) estão isoladas na unit `ClsAbastecimento.pas`, desacopladas do formulário visual.
* **Camada de Persistência (DataModule):** A conexão com o banco e querys principais estão centralizadas.
* **Interface (View):** Formulários limpos, contendo apenas a lógica de interação com o usuário.

## Funcionalidades Principais
1.  **Registro de Abastecimento:**
    * Seleção dinâmica de bombas cadastradas no banco.
    * Cálculo automático do valor do imposto (13%) ao digitar o valor total.
    * Bloqueio de caracteres inválidos (apenas números e vírgula permitidos).
2.  **Relatórios Gerenciais:**
    * Filtro por período (Data Inicial e Final).
    * Agrupamento de dados e totalizadores de valor.
3.  **Impressão:**
    * Geração de comprovante visual utilizando **Fortes Report**.

## Notas sobre Testes Unitários
O sistema foi projetado para suportabilidade de testes:
* A lógica de cálculo de impostos reside em uma classe isolada (`TAbastecimento`), permitindo testes unitários puros.
* *Obs: O framework DUnitX não foi incluído no commit final devido a especificidades de configuração do ambiente Community Edition, mas a estrutura do código está pronta para recebê-lo.*

## Como Executar o Projeto
1.  Clone este repositório:
    ```bash
    git clone [https://github.com/amandaelajouz/Teste-T-cnico-Posto.git](https://github.com/amandaelajouz/Teste-T-cnico-Posto.git)
    ```
2.  **Banco de Dados:**
    * Certifique-se de ter o **Firebird** instalado.
    * O arquivo `ABCPOSTO.FDB` encontra-se na raiz do projeto (ou pasta DB).
    * Verifique o componente `FDConnection` no `DmConexao` para apontar para o caminho correto do arquivo em sua máquina.
3.  Abra o arquivo `Projeto.dproj` no Delphi.
4.  Compile e execute (F9).

## Usuários pré-cadastrados 
1. usuário : admin 
   senha : 123
   usuário : amanda
   senha: 123
---
Desenvolvido por **Amanda El Ajouz de Oliveira**
