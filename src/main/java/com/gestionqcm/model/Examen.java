package com.gestionqcm.model;

public class Examen {
    private int numExam;
    private String numEtudiant;
    private String anneeUniv;
    private int note;

    public Examen() {}

    public Examen(String numEtudiant, String anneeUniv, int note) {
        this.numEtudiant = numEtudiant;
        this.anneeUniv   = anneeUniv;
        this.note        = note;
    }

    public int    getNumExam()      { return numExam; }
    public String getNumEtudiant()  { return numEtudiant; }
    public String getAnneeUniv()    { return anneeUniv; }
    public int    getNote()         { return note; }

    public void setNumExam(int numExam)           { this.numExam = numExam; }
    public void setNumEtudiant(String numEtudiant){ this.numEtudiant = numEtudiant; }
    public void setAnneeUniv(String anneeUniv)    { this.anneeUniv = anneeUniv; }
    public void setNote(int note)                 { this.note = note; }
}