# Blueprint: Aplicativo de Organização de Partidas

## 1. Visão Geral
Um aplicativo para celular e tablet Android, focado em acessibilidade, para organizar partidas de futebol amistosas. O app funcionará 100% offline, permitindo que usuários cadastrem jogadores, montem times de forma manual ou automática, controlem o placar e visualizem um histórico de jogos. A interface será intuitiva, com fontes grandes e alto contraste, projetada para pessoas com pouca experiência digital e dificuldades de visão.

---

## 2. Design e Estilo (Foco em Acessibilidade)

*   **Paleta de Cores:**
    *   **Principal/Destaque:** Verde (`#4CAF50`) - Usado para botões primários, navegação ativa e elementos positivos.
    *   **Perigo/Exclusão:** Vermelho (`#F44336`) - Usado para botões de exclusão, finalizar partida e alertas críticos.
    *   **Atenção/Alerta:** Amarelo (`#FFC107`) - Usado para avisos e estados de atenção.
    *   **Fundo:** Um cinza bem escuro para o modo escuro (`#121212`) e branco para o modo claro, garantindo alto contraste.
    *   **Texto:** Branco ou um cinza muito claro sobre fundos escuros, e preto sobre fundos claros.

*   **Tipografia:**
    *   **Fonte:** `GoogleFonts.Roboto` será usado por sua excelente legibilidade em telas digitais.
    *   **Tamanhos:** Os tamanhos de fonte serão generosos. Títulos de tela terão no mínimo `24sp`, texto de corpo no mínimo `16sp`, e os placares serão exibidos em tamanho extra grande.

*   **Layout e Componentes:**
    *   **Espaçamento:** Layouts limpos e arejados, com bastante espaço entre os elementos.
    *   **Botões e Ícones:** Botões grandes, com áreas de toque generosas. Ícones serão sempre acompanhados de texto descritivo.
    *   **Navegação Principal:** Uma `BottomNavigationBar` para alternar facilmente entre as seções: **Jogadores**, **Nova Partida** e **Histórico**.

---

## 3. Funcionalidades (MVP)

*   **Tela 1: Gerenciamento de Jogadores (`/jogadores`)**
    *   Visualização de uma lista com todos os jogadores cadastrados.
    *   Um botão flutuante de "+" para adicionar um novo jogador.
    *   Cada item da lista terá um botão para editar ou remover o jogador.
    *   **Formulário de Jogador:**
        *   Campos: Nome (obrigatório), Número da Camisa, Posição (ex: Goleiro, Zagueiro, Atacante).
        *   Opcional: Upload de Foto (usando um seletor de imagens do dispositivo), Nível de Habilidade (um slider de 1 a 5).
        *   Toggle/Switch: "Marcar como jogador da casa".

*   **Tela 2: Criação de Partida (`/nova-partida`)**
    *   **Passo 1: Seleção de Jogadores:** Exibe a lista de todos os jogadores. O usuário toca nos jogadores para selecioná-los para a partida. Os "jogadores da casa" podem aparecer no topo da lista para facilitar a seleção.
    *   **Passo 2: Montagem dos Times:**
        *   **Opção Automática:** Um botão grande "Sortear Times" que divide os jogadores selecionados aleatoriamente em "Time A" e "Time B".
        *   **Opção Manual:** Uma interface com duas colunas (Time A, Time B) onde os "cards" dos jogadores podem ser arrastados e soltos para formar as equipes.
    *   Um botão "Iniciar Jogo" que fica habilitado após os times serem formados.

*   **Tela 3: Tela da Partida (Placar)**
    *   Exibe os nomes dos times e a lista de jogadores de cada um.
    *   Um placar central com números grandes.
    *   Botões `+` gigantes para adicionar gols a cada time.
    *   Um botão "Finalizar Partida" (em vermelho) que, ao ser pressionado, salva o resultado e navega para a tela de Histórico.

*   **Tela 4: Histórico de Partidas (`/historico`)**
    *   Uma lista cronológica de todas as partidas finalizadas.
    *   Cada item da lista mostrará: "Time A vs Time B", o placar final ("5 x 3"), e a data da partida.

---

## 4. Arquitetura e Dados (Offline-First)

*   **Persistência de Dados:** `sqflite`. Usaremos um banco de dados SQL local para armazenar as tabelas de `Jogadores` e `Partidas`, garantindo que todos os dados funcionem offline.
*   **Gerenciamento de Estado:** `provider`. Usaremos o `ChangeNotifierProvider` para gerenciar o estado global da aplicação, como a lista de jogadores e o tema (claro/escuro), notificando a UI sobre quaisquer mudanças.
*   **Estrutura do Projeto:** Arquitetura "Feature-first", organizando o código em pastas por funcionalidade:
    *   `lib/src/features/players` (Gerenciamento de Jogadores)
    *   `lib/src/features/match_setup` (Criação e Montagem dos Times)
    *   `lib/src/features/gameplay` (Tela do Placar)
    *   `lib/src/features/history` (Histórico)
    *   `lib/src/shared` (Widgets, modelos e serviços compartilhados)

---