package br.com.campeonatos.controller;

import br.com.campeonatos.model.Jogo;
import br.com.campeonatos.model.Partida;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class CampeonatoController {

    private List<Jogo> jogos = new ArrayList<>();
    private List<Partida> partidas = new ArrayList<>();
    private int proximoIdJogo = 1;
    private int proximoIdPartida = 1;

    public CampeonatoController() {
        // Exemplos iniciais do wireframe
        Jogo rocket = new Jogo(proximoIdJogo++, "Rocket League", "Esporte", 6);
        Jogo brawl = new Jogo(proximoIdJogo++, "Brawlhalla", "Luta", 2);
        Jogo mario = new Jogo(proximoIdJogo++, "Mario Kart", "Corrida", 4);

        jogos.add(rocket);
        jogos.add(brawl);
        jogos.add(mario);

        partidas.add(new Partida(proximoIdPartida++, "Duelo da turma", 6, LocalDate.of(2026, 12, 15), "Online", rocket));
        partidas.add(new Partida(proximoIdPartida++, "Desafio do intervalo", 2, LocalDate.of(2026, 12, 16), "Presencial", brawl));
        partidas.add(new Partida(proximoIdPartida++, "Corrida de sexta", 4, LocalDate.of(2026, 12, 18), "Presencial", mario));
        partidas.add(new Partida(proximoIdPartida++, "Revanche dos amigos", 6, LocalDate.of(2026, 12, 19), "Online", rocket));
    }

    // 1. Página Inicial
    @GetMapping("/")
    public String inicio(Model model) {
        model.addAttribute("totalJogos", jogos.size());
        model.addAttribute("totalPartidas", partidas.size());
        return "index";
    }

    // 2. Formulário de Novo Jogo
    @GetMapping("/jogos/novo")
    public String novoJogo() {
        return "jogo-form";
    }

    // Salva o jogo e redireciona para /jogos
    @PostMapping("/jogos")
    public String salvarJogo(Jogo jogo) {
        jogo.setId(proximoIdJogo++);
        jogos.add(jogo);
        return "redirect:/jogos";
    }

    // 3. Tabela de Jogos
    @GetMapping("/jogos")
    public String listarJogos(Model model) {
        Map<Integer, Integer> qtdPartidas = new HashMap<>();

        for (Jogo j : jogos) {
            int contador = 0;
            for (Partida p : partidas) {
                if (p.getJogo().getId() == j.getId()) {
                    contador++;
                }
            }
            qtdPartidas.put(j.getId(), contador);
        }

        model.addAttribute("jogos", jogos);
        model.addAttribute("qtdPartidas", qtdPartidas);
        return "jogos";
    }

    // 4. Formulário de Nova Partida
    @GetMapping("/partidas/nova")
    public String novaPartida(Model model) {
        model.addAttribute("jogos", jogos);
        return "partida-form";
    }

    // Salva a partida vinculando o objeto Jogo
    @PostMapping("/partidas")
    public String salvarPartida(@RequestParam String nome,
                                @RequestParam int participantes,
                                @RequestParam LocalDate data,
                                @RequestParam int jogoId,
                                @RequestParam String modalidade) {
        Jogo jogoEscolhido = null;

        for (Jogo j : jogos) {
            if (j.getId() == jogoId) {
                jogoEscolhido = j;
                break;
            }
        }

        if (jogoEscolhido != null) {
            Partida partida = new Partida(
                proximoIdPartida++,
                nome,
                participantes,
                data,
                modalidade,
                jogoEscolhido
            );
            partidas.add(partida);
        }

        return "redirect:/partidas";
    }

    // 5. Tabela de Partidas
    @GetMapping("/partidas")
    public String listarPartidas(Model model) {
        model.addAttribute("partidas", partidas);
        return "partidas";
    }

    // Bônus: Excluir partida
    @PostMapping("/partidas/{id}/excluir")
    public String excluirPartida(@PathVariable int id) {
        for (int i = 0; i < partidas.size(); i++) {
            if (partidas.get(i).getId() == id) {
                partidas.remove(i);
                break;
            }
        }
        return "redirect:/partidas";
    }
}
