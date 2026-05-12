package com.gestionqcm.dao;

import com.gestionqcm.model.Examen;
import com.gestionqcm.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExamenDAO {

    public void inserer(Examen ex) throws SQLException {
        String sql = "INSERT INTO EXAMEN (num_etudiant, annee_univ, note) VALUES (?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, ex.getNumEtudiant());
            ps.setString(2, ex.getAnneeUniv());
            ps.setInt(3, ex.getNote());
            ps.executeUpdate();
        }
    }

    // Pour la liste des notes
    public List<Object[]> listerNotes() throws SQLException {
        List<Object[]> liste = new ArrayList<>();
        String sql = """
            SELECT e.num_etudiant, e.nom, e.prenoms, e.niveau,
                   ex.annee_univ, ex.note
            FROM EXAMEN ex
            JOIN ETUDIANT e ON ex.num_etudiant = e.num_etudiant
            ORDER BY ex.annee_univ DESC, e.nom
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(new Object[]{
                        rs.getString("num_etudiant"),
                        rs.getString("nom"),
                        rs.getString("prenoms"),
                        rs.getString("niveau"),
                        rs.getString("annee_univ"),
                        rs.getInt("note")
                });
            }
        }
        return liste;
    }

    // Pour le classement — moyenne par étudiant, meilleure note
    public List<Object[]> classement() throws SQLException {
        List<Object[]> liste = new ArrayList<>();
        String sql = """
            SELECT e.num_etudiant, e.nom, e.prenoms, e.niveau,
                   MAX(ex.note) AS meilleure_note,
                   COUNT(ex.num_exam) AS nb_passages
            FROM EXAMEN ex
            JOIN ETUDIANT e ON ex.num_etudiant = e.num_etudiant
            GROUP BY e.num_etudiant, e.nom, e.prenoms, e.niveau
            ORDER BY meilleure_note DESC
            """;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(new Object[]{
                        rs.getString("num_etudiant"),
                        rs.getString("nom"),
                        rs.getString("prenoms"),
                        rs.getString("niveau"),
                        rs.getInt("meilleure_note"),
                        rs.getInt("nb_passages")
                });
            }
        }
        return liste;
    }
}