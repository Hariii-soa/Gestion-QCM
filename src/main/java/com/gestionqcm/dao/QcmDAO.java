package com.gestionqcm.dao;

import com.gestionqcm.model.QCM;
import com.gestionqcm.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QcmDAO {

    public List<QCM> listerTous() throws SQLException {
        List<QCM> liste = new ArrayList<>();
        String sql = "SELECT * FROM QCM ORDER BY num_quest";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(mapRow(rs));
            }
        }
        return liste;
    }

    public void ajouter(QCM q) throws SQLException {
        String sql = "INSERT INTO QCM (question,reponse1,reponse2,reponse3,reponse4,bonne_reponse) VALUES (?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, q.getQuestion());
            ps.setString(2, q.getReponse1());
            ps.setString(3, q.getReponse2());
            ps.setString(4, q.getReponse3());
            ps.setString(5, q.getReponse4());
            ps.setInt(6, q.getBonneReponse());
            ps.executeUpdate();
        }
    }

    public void modifier(QCM q) throws SQLException {
        String sql = "UPDATE QCM SET question=?,reponse1=?,reponse2=?,reponse3=?,reponse4=?,bonne_reponse=? WHERE num_quest=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, q.getQuestion());
            ps.setString(2, q.getReponse1());
            ps.setString(3, q.getReponse2());
            ps.setString(4, q.getReponse3());
            ps.setString(5, q.getReponse4());
            ps.setInt(6, q.getBonneReponse());
            ps.setInt(7, q.getNumQuest());
            ps.executeUpdate();
        }
    }

    public void supprimer(int numQuest) throws SQLException {
        String sql = "DELETE FROM QCM WHERE num_quest=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, numQuest);
            ps.executeUpdate();
        }
    }

    public QCM trouverParId(int numQuest) throws SQLException {
        String sql = "SELECT * FROM QCM WHERE num_quest=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, numQuest);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    // 10 questions aléatoires pour l'examen
    public List<QCM> dixQuestionsAleatoires() throws SQLException {
        List<QCM> liste = new ArrayList<>();
        String sql = "SELECT * FROM QCM ORDER BY RANDOM() LIMIT 10";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(mapRow(rs));
            }
        }
        return liste;
    }

    private QCM mapRow(ResultSet rs) throws SQLException {
        return new QCM(
                rs.getInt("num_quest"),
                rs.getString("question"),
                rs.getString("reponse1"),
                rs.getString("reponse2"),
                rs.getString("reponse3"),
                rs.getString("reponse4"),
                rs.getInt("bonne_reponse")
        );
    }
}
