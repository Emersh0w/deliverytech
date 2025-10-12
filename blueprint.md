# Blueprint: Aplicativo de Organização de Partidas

## 1. Visão Geral
Um aplicativo para celular e tablet Android, focado em acessibilidade, para organizar partidas de futebol amistosas. O app funcionará 100% offline, permitindo que usuários cadastrem jogadores, montem times de forma manual ou automática, controlem o placar e visualizem um histórico de jogos. A interface será intuitiva, com fontes grandes e alto contraste, projetada para pessoas com pouca experiência digital e dificuldades de visão.

---

## 2. Design e Estilo (Foco em Acessibilidade)

*   **Tema e Cores (Feedback v2):**
    *   **Tema Principal:** Tema claro (Light Mode) como padrão para garantir máxima visibilidade sob a luz do dia.
    *   **Paleta:** Fundo branco ou quase branco, com cores de alto contraste para textos e elementos interativos. O verde será usado como cor de destaque para ações primárias.
*   **Tipografia:**
    *   **Fonte:** `Roboto` (padrão do Material Design), por sua clareza e legibilidade.
    *   **Tamanhos:** Hierarquia de fontes clara e consistente (títulos grandes, subtítulos e corpo de texto), com tamanhos de fonte base maiores que o padrão para facilitar a leitura.
*   **Layout e Componentes:**
    *   **Espaçamento:** Layouts limpos e arejados, com bastante espaço entre os elementos.
    *   **Botões e Ícones:** Botões grandes, com áreas de toque generosas. Ícones serão sempre acompanhados de texto descritivo.
    *   **Navegação Principal:** Uma `BottomNavigationBar` para alternar facilmente entre as seções: **Jogadores**, **Nova Partida** e **Histórico**.
    *   **Divisores Visuais:** Uso de linhas finas e sutis mudanças de cor de fundo para separar seções, como a área de conteúdo e barras de ações.

---

## 3. Funcionalidades (MVP)

### 3.1. Gerenciamento de Jogadores
*   **Tela Principal (`PlayersScreen`):**
    *   Exibe a lista de todos os jogadores cadastrados.
    *   Permite excluir um jogador com um diálogo de confirmação.
    *   Botão flutuante (+) para adicionar um novo jogador.
*   **Tela de Adicionar/Editar Jogador (`AddEditPlayerScreen`):**
    *   **Campos:** Foto, Nome, Número da Camisa, Nível de Habilidade (1-5) e se é "Jogador da Casa".
    *   **Seleção de Posição (Feedback v2):** Um seletor de tags/badges com as opções: `Goleiro`, `Lateral`, `Zagueiro`, `Volante`, `Meia`, `Atacante`.
    *   **Botão de Ação (Feedback v2):** Um botão verde, no rodapé, com ícone `+` e texto "Criar Jogador" (ou "Salvar Alterações" na edição).

### 3.2. Montagem de Partida
*   **Tela de Seleção (`MatchSetupScreen`):**
    *   Lista todos os jogadores cadastrados com checkboxes.
    *   O usuário seleciona os jogadores que participarão da partida.
*   **Tela de Montagem dos Times (`TeamAssemblyScreen`):**
    *   **Sorteio Automático:** Botão para dividir os jogadores selecionados aleatoriamente em dois times (Time A e Time B).
    *   **Montagem Manual:** Permite arrastar e soltar (Drag and Drop) os jogadores entre os times para ajustes manuais.
    *   Botão para iniciar a partida, que leva à tela de gameplay.

### 3.3. Gameplay (Placar)
*   **Tela de Jogo (`GameScreen`):**
    *   Exibe os times e o placar atual (inicialmente 0 a 0).
    *   Botões de `+` e `-` para ajustar o placar de cada time.
    *   Timer/cronômetro para a partida (funcionalidade futura).
    *   Botão para "Finalizar Partida", que salva o resultado e redireciona para a tela de histórico.

### 3.4. Histórico de Partidas
*   **Tela de Histórico (`HistoryScreen`):**
    *   Lista as partidas anteriores, mostrando os times, o placar final e a data.

---

## 4. Estrutura Técnica

*   **Linguagem e Framework:** Dart e Flutter.
*   **Persistência de Dados:** `sqflite`. Usaremos um banco de dados SQL local para armazenar as tabelas de `Jogadores` e `Partidas`, garantindo que todos os dados funcionem offline.
*   **Gerenciamento de Estado:** `provider`. Usaremos o `ChangeNotifierProvider` para gerenciar o estado global da aplicação, como a lista de jogadores, notificando a UI sobre quaisquer mudanças.
*   **Estrutura do Projeto:** Arquitetura "Feature-first", organizando o código em pastas por funcionalidade:
    *   `lib/src/features/players` (Gerenciamento de Jogadores)
    *   `lib/src/features/match_setup` (Criação e Montagem dos Times)
    *   `lib/src/features/gameplay` (Tela do Placar)
    *   `lib/src/features/history` (Histórico)
    *   `lib/src/shared` (Widgets, modelos e serviços compartilhados)

---
