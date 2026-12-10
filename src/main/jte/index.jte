@param int totalJogos
@param int totalPartidas

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Início • Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    @template.menu(pagina = "inicio")

    <main class="container principal">
        <section class="hero">
            <span class="etiqueta">ORGANIZADOR DE PARTIDAS</span>
            <h1>Qual vai ser a próxima partida?</h1>
            <p class="subtitulo">Escolha seus jogos favoritos e combine as partidas da turma.</p>

            <div class="botoes">
                <a href="/jogos/novo" class="btn btn-primario">1. Cadastrar jogo</a>
                <a href="/partidas/nova" class="btn btn-secundario">2. Marcar partida</a>
            </div>
        </section>

        <section class="contadores">
            <a href="/jogos" class="card-contador">
                <strong>${totalJogos}</strong>
                <span>jogos cadastrados</span>
            </a>

            <a href="/partidas" class="card-contador">
                <strong>${totalPartidas}</strong>
                <span>partidas marcadas</span>
            </a>
        </section>
    </main>
</body>
</html>
