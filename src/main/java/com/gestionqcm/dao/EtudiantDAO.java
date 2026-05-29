package com.gestionqcm.dao;

import com.gestionqcm.model.Etudiant;
import com.gestionqcm.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.LinkedHashMap;
import java.util.Map;

public class EtudiantDAO {

    // Lister tous les étudiants
    public List<Etudiant> listerTous() throws SQLException {
        List<Etudiant> liste = new ArrayList<>();
        String sql = "SELECT * FROM ETUDIANT ORDER BY nom";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(new Etudiant(
                        rs.getString("num_etudiant"),
                        rs.getString("nom"),
                        rs.getString("prenoms"),
                        rs.getString("niveau"),
                        rs.getString("adr_email")
                ));
            }
        }
        return liste;
    }

    // Ajouter un étudiant
    public void ajouter(Etudiant e) throws SQLException {
        String sql = "INSERT INTO ETUDIANT VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, e.getNumEtudiant());
            ps.setString(2, e.getNom());
            ps.setString(3, e.getPrenoms());
            ps.setString(4, e.getNiveau());
            ps.setString(5, e.getAdrEmail());
            ps.executeUpdate();
        }
    }

    // Modifier un étudiant
    public void modifier(Etudiant e) throws SQLException {
        String sql = "UPDATE ETUDIANT SET nom=?, prenoms=?, niveau=?, adr_email=? WHERE num_etudiant=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, e.getNom());
            ps.setString(2, e.getPrenoms());
            ps.setString(3, e.getNiveau());
            ps.setString(4, e.getAdrEmail());
            ps.setString(5, e.getNumEtudiant());
            ps.executeUpdate();
        }
    }

    // Supprimer un étudiant
    public void supprimer(String numEtudiant) throws SQLException {
        String sql = "DELETE FROM ETUDIANT WHERE num_etudiant=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, numEtudiant);
            ps.executeUpdate();
        }
    }

    // Effectif par niveau
    public Map<String, Integer> effectifParNiveau() throws SQLException {
        Map<String, Integer> map = new LinkedHashMap<>();
        String sql = "SELECT niveau, COUNT(*) AS effectif FROM ETUDIANT GROUP BY niveau ORDER BY niveau";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                map.put(rs.getString("niveau"), rs.getInt("effectif"));
            }
        }
        return map;
    }

    // Rechercher par numéro ou nom (LIKE)
    public List<Etudiant> rechercher(String motCle) throws SQLException {
        List<Etudiant> liste = new ArrayList<>();
        String sql = "SELECT * FROM ETUDIANT WHERE num_etudiant LIKE ? OR nom LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + motCle + "%");
            ps.setString(2, "%" + motCle + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    liste.add(new Etudiant(
                            rs.getString("num_etudiant"),
                            rs.getString("nom"),
                            rs.getString("prenoms"),
                            rs.getString("niveau"),
                            rs.getString("adr_email")
                    ));
                }
            }
        }
        return liste;
    }

    // Trouver par numéro exact
    public Etudiant trouverParId(String numEtudiant) throws SQLException {
        String sql = "SELECT * FROM ETUDIANT WHERE num_etudiant=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, numEtudiant);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Etudiant(
                            rs.getString("num_etudiant"),
                            rs.getString("nom"),
                            rs.getString("prenoms"),
                            rs.getString("niveau"),
                            rs.getString("adr_email")
                    );
                }
            }
        }
        return null;
    }
}