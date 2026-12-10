@import br.com.campeonatos.model.Jogo
@import java.util.List
@param List<Jogo> jogos

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nova Partida • Campeonatos de Jogos</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    @template.menu(pagina = "nova-partida")

    <main class="container principal">
        <section class="cabecalho">
            <h1>Nova Partida</h1>
            <p class="subtitulo">Escolha o jogo e marque a próxima partida.</p>
        </section>

        <section class="card form-box">
            @if(jogos.isEmpty())
                <div class="vazio">
                    <h2>Cadastre um jogo primeiro.</h2>
                    <p class="subtitulo">Você precisa cadastrar um jogo antes de marcar uma partida.</p>
                    <a href="/jogos/novo" class="btn btn-primario">Cadastrar jogo</a>
                </div>
            @else
                <form method="post" action="/partidas">
                    <div class="campo">
                        <label for="nome">Nome da partida</label>
                        <input type="text" id="nome" name="nome" placeholder="Ex: Duelo da turma" required>
                    </div>

                    <div class="duas-colunas">
                        <div class="campo">
                            <label for="participantes">Participantes</label>
                            <input type="number" id="participantes" name="participantes" min="2" placeholder="Ex: 6" required>
                        </div>

                        <div class="campo">
                            <label for="data">Data</label>
                            <input type="date" id="data" name="data" required>
                        </div>
                    </div>

                    <div class="campo">
                        <label for="jogoId">Jogo</label>
                        <select id="jogoId" name="jogoId" required>
                            <option value="">Selecione...</option>
                            @for(var j : jogos)
                                <option value="${j.getId()}">${j.getId()} - ${j.getNome()}</option>
                            @endfor
                        </select>
                    </div>

                    <div class="campo">
                        <label>Modalidade</label>
                        <div class="radios">
                            <label class="radio-opcao">
                                <input type="radio" name="modalidade" value="Online" checked> Online
                            </label>
                            <label class="radio-opcao">
                                <input type="radio" name="modalidade" value="Presencial"> Presencial
                            </label>
                        </div>
                    </div>

                    <div class="botoes">
                        <button type="submit" class="btn btn-primario">Salvar partida</button>
                        <a href="/partidas" class="btn btn-secundario">Cancelar</a>
                    </div>
                </form>
            @endif
        </section>
    </main>
</body>
</html>
