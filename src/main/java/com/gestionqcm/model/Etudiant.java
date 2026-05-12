package com.gestionqcm.model;

public class Etudiant {
        private String numEtudiant;
        private String nom;
        private String prenoms;
        private String niveau;
        private String adrEmail;

        // Constructeur vide
        public Etudiant() {}

        // Constructeur complet
        public Etudiant(String numEtudiant, String nom, String prenoms,
                        String niveau, String adrEmail) {
            this.numEtudiant = numEtudiant;
            this.nom = nom;
            this.prenoms = prenoms;
            this.niveau = niveau;
            this.adrEmail = adrEmail;
        }

        // Getters
        public String getNumEtudiant() { return numEtudiant; }
        public String getNom()         { return nom; }
        public String getPrenoms()     { return prenoms; }
        public String getNiveau()      { return niveau; }
        public String getAdrEmail()    { return adrEmail; }

        // Setters
        public void setNumEtudiant(String numEtudiant) { this.numEtudiant = numEtudiant; }
        public void setNom(String nom)                 { this.nom = nom; }
        public void setPrenoms(String prenoms)         { this.prenoms = prenoms; }
        public void setNiveau(String niveau)           { this.niveau = niveau; }
        public void setAdrEmail(String adrEmail)       { this.adrEmail = adrEmail; }

}
