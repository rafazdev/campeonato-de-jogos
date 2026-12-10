package br.com.campeonatos.model;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class Partida {

    private int id;
    private String nome;
    private int participantes;
    private LocalDate data;
    private String modalidade;
    private Jogo jogo;

    public Partida() {
    }

    public Partida(int id, String nome, int participantes, LocalDate data, String modalidade, Jogo jogo) {
        this.id = id;
        this.nome = nome;
        this.participantes = participantes;
        this.data = data;
        this.modalidade = modalidade;
        this.jogo = jogo;
    }

    public String getDataFormatada() {
        if (data == null) {
            return "-";
        }
        DateTimeFormatter formato = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        return data.format(formato);
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public int getParticipantes() {
        return participantes;
    }

    public void setParticipantes(int participantes) {
        this.participantes = participantes;
    }

    public LocalDate getData() {
        return data;
    }

    public void setData(LocalDate data) {
        this.data = data;
    }

    public String getModalidade() {
        return modalidade;
    }

    public void setModalidade(String modalidade) {
        this.modalidade = modalidade;
    }

    public Jogo getJogo() {
        return jogo;
    }

    public void setJogo(Jogo jogo) {
        this.jogo = jogo;
    }
}
