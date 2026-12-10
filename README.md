# Campeonatos de Jogos

Sistema web para gerenciamento de jogos e partidas de campeonatos, desenvolvido em Java com Spring Boot e templates JTE.
GRUPO: 
JESSÉ DAVID
JOÃO PEDRO VIEIRA
KAUÃ LEVIK
RAFAEL MARINHO
## Tecnologias Utilizadas

- **Java 21**
- **Spring Boot 3.4.5**
- **JTE (Java Template Engine) 3.1.16**
- **Maven**
- **HTML5 & CSS3**

## Estrutura do Projeto

```text
├── .gitignore
├── README.md
├── pom.xml
└── src/
    └── main/
        ├── java/br/com/campeonatos/
        │   ├── CampeonatosApplication.java
        │   ├── controller/
        │   │   └── CampeonatoController.java
        │   └── model/
        │       ├── Jogo.java
        │       └── Partida.java
        ├── jte/
        │   ├── index.jte
        │   ├── jogo-form.jte
        │   ├── jogos.jte
        │   ├── menu.jte
        │   ├── partida-form.jte
        │   └── partidas.jte
        └── resources/
            ├── application.properties
            └── static/css/style.css
```

## Como Executar

1. Certifique-se de ter o **Java 21** e o **Maven** instalados em sua máquina.
2. Na raiz do projeto, execute:
   ```bash
   mvn spring-boot:run
   ```
3. Acesse a aplicação no navegador em:
   ```text
   http://localhost:8080
   ```
