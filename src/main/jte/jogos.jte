@import br.com.campeonatos.model.Jogo
@import java.util.List
@import java.util.Map
@param List<Jogo> jogos
@param Map<Integer, Integer> qtdPartidas

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jogos • Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    @template.menu(pagina = "jogos")

    <main class="container principal">
        <section class="cabecalho-linha">
            <div>
                <h1>Jogos (${jogos.size()})</h1>
                <p class="subtitulo">Jogos cadastrados para as disputas.</p>
            </div>
            <a href="/jogos/novo" class="btn btn-primario">+ Novo jogo</a>
        </section>

        <section class="card">
            @if(jogos.isEmpty())
                <div class="vazio">
                    <p>Nenhum jogo cadastrado ainda.</p>
                    <a href="/jogos/novo" class="btn btn-primario">Cadastrar primeiro jogo</a>
                </div>
            @else
                <div class="tabela-scroll">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nome</th>
                                <th>Gênero</th>
                                <th>Jogadores</th>
                                <th>Qtd. partidas</th>
                            </tr>
                        </thead>
                        <tbody>
                            @for(var j : jogos)
                                <tr>
                                    <td class="texto-suave">#${j.getId()}</td>
                                    <td class="texto-destaque">${j.getNome()}</td>
                                    <td><span class="tag">${j.getGenero()}</span></td>
                                    <td>${j.getJogadores()}</td>
                                    <td><span class="tag">${qtdPartidas.get(j.getId())}</span></td>
                                </tr>
                            @endfor
                        </tbody>
                    </table>
                </div>
            @endif
        </section>
    </main>
</body>
</html>
