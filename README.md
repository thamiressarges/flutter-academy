# 🎥 Flutter Academy — Aplicativo de Vídeos Educacionais em Flutter

O **Flutter Academy** é um aplicativo mobile desenvolvido em **Flutter** que consome a **YouTube Data API v3** para exibir e reproduzir vídeos dentro do próprio app.  
A proposta do projeto é criar uma plataforma simples, funcional e visualmente agradável para pesquisar e assistir vídeos educacionais, tudo em um só lugar.

---

## 🚀 Sobre o Projeto

A ideia do Flutter Academy nasceu da vontade de integrar a praticidade do YouTube com a flexibilidade do Flutter.  
Com ele, o usuário pode pesquisar vídeos, visualizar resultados e reproduzi-los sem precisar sair do aplicativo.  
O foco foi construir uma base sólida, aplicando boas práticas de organização de código, uso de APIs REST e design responsivo.

---

## 💡 Funcionalidades

O aplicativo possui duas áreas principais: a tela **Início**, responsável por listar os vídeos pesquisados, e a aba **Biblioteca**, planejada para armazenar vídeos salvos futuramente.  
Além disso, o app conta com uma **barra de navegação inferior** para facilitar a troca de telas e uma **busca personalizada** integrada à API do YouTube.

Durante a navegação, o usuário pode selecionar qualquer vídeo da lista para abrir um **player embutido**, desenvolvido com o pacote `youtube_player_flutter`, que garante uma experiência fluida e intuitiva.

---

## 📱 Estrutura do Projeto

A estrutura do Alexandria foi pensada para ser clara e fácil de manter.  
Toda a parte lógica é separada da interface, garantindo melhor organização e escalabilidade.

A comunicação com o YouTube é feita por meio de uma classe responsável por buscar os dados e convertê-los em objetos do tipo **Video**, que armazenam informações como título, descrição, imagem e canal.

As telas do aplicativo foram divididas por responsabilidade:

- **Início**: exibe os vídeos pesquisados.  
- **Reprodutor de vídeo**: abre o player interno para reprodução do conteúdo.  
- **Biblioteca**: exibe os vídeos salvos pelo usuário (em breve).  
- **Home**: controla a navegação principal e integra todas as telas.  

Essa divisão torna o código mais limpo e facilita a implementação de novas funcionalidades no futuro.

---

## 🧠 Tecnologias e Conceitos Utilizados

O Flutter Academy foi desenvolvido utilizando **Flutter (Dart)** como framework principal, com integração à **YouTube Data API v3** para buscar e exibir vídeos em tempo real.  
O projeto também faz uso da biblioteca **youtube_player_flutter**, responsável pela reprodução dos vídeos dentro do app, e do pacote **HTTP**, utilizado para o consumo da API.

Além das tecnologias, foram aplicados conceitos importantes, como:

- Consumo de dados via API REST  
- Manipulação de dados assíncronos com `FutureBuilder`  
- Navegação entre telas e passagem de parâmetros  
- Organização modular e boas práticas de interface  

