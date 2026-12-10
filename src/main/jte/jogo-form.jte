<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Novo Jogo • Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    @template.menu(pagina = "novo-jogo")

    <main class="container principal">
        <section class="cabecalho">
            <h1>Novo Jogo</h1>
            <p class="subtitulo">Cadastre um jogo para usar nas partidas da turma.</p>
        </section>

        <section class="card form-box">
            <form method="post" action="/jogos">
                <div class="campo">
                    <label for="nome">Nome</label>
                    <input type="text" id="nome" name="nome" placeholder="Ex: Rocket League" required>
                </div>

                <div class="campo">
                    <label for="genero">Gênero</label>
                    <input type="text" id="genero" name="genero" placeholder="Ex: Esporte" required>
                </div>

                <div class="campo">
                    <label for="jogadores">Jogadores por partida</label>
                    <input type="number" id="jogadores" name="jogadores" min="1" placeholder="Ex: 6" required>
                </div>

                <div class="botoes">
                    <button type="submit" class="btn btn-primario">Salvar jogo</button>
                    <a href="/jogos" class="btn btn-secundario">Cancelar</a>
                </div>
            </form>
        </section>
    </main>
</body>
</html>
