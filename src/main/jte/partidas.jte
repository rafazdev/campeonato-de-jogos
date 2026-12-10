@import br.com.campeonatos.model.Partida
@import java.util.List
@param List<Partida> partidas

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Partidas • Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    @template.menu(pagina = "partidas")

    <main class="container principal">
        <section class="cabecalho-linha">
            <div>
                <h1>Partidas (${partidas.size()})</h1>
                <p class="subtitulo">Partidas marcadas e os jogos vinculados.</p>
            </div>
            <a href="/partidas/nova" class="btn btn-primario">+ Nova partida</a>
        </section>

        <section class="card">
            @if(partidas.isEmpty())
                <div class="vazio">
                    <p>Nenhuma partida marcada ainda.</p>
                    <a href="/partidas/nova" class="btn btn-primario">Marcar primeira partida</a>
                </div>
            @else
                <div class="tabela-scroll">
                    <table>
                        <thead>
                            <tr>
                                <th>Partida</th>
                                <th>Jogo</th>
                                <th>Participantes</th>
                                <th>Data</th>
                                <th>Modalidade</th>
                                <th>Ação</th>
                            </tr>
                        </thead>
                        <tbody>
                            @for(var p : partidas)
                                <tr>
                                    <td class="texto-destaque">${p.getNome()}</td>
                                    <td><span class="tag tag-jogo">${p.getJogo().getNome()}</span></td>
                                    <td>${p.getParticipantes()}</td>
                                    <td>${p.getDataFormatada()}</td>
                                    <td><span class="tag">${p.getModalidade()}</span></td>
                                    <td>
                                        <form method="post" action="/partidas/${p.getId()}/excluir">
                                            <button type="submit" class="btn btn-excluir">Excluir</button>
                                        </form>
                                    </td>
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
