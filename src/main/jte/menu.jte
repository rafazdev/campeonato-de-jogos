@param String pagina = ""

<header class="topo">
    <div class="container topo-conteudo">
        <a href="/" class="marca">🎮 Campeonatos de Jogos</a>

        <nav class="menu">
            <a href="/" class="${"inicio".equals(pagina) ? "ativo" : ""}">Início</a>
            <a href="/jogos" class="${"jogos".equals(pagina) ? "ativo" : ""}">Jogos</a>
            <a href="/jogos/novo" class="${"novo-jogo".equals(pagina) ? "ativo" : ""}">Novo Jogo</a>
            <a href="/partidas" class="${"partidas".equals(pagina) ? "ativo" : ""}">Partidas</a>
            <a href="/partidas/nova" class="${"nova-partida".equals(pagina) ? "ativo" : ""}">Nova Partida</a>
        </nav>
    </div>
</header>
