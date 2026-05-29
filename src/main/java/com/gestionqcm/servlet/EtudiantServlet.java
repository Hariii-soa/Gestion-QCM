package com.gestionqcm.servlet;

import com.gestionqcm.dao.EtudiantDAO;
import com.gestionqcm.model.Etudiant;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/etudiants")
public class EtudiantServlet extends HttpServlet {

    private final EtudiantDAO dao = new EtudiantDAO();

    // Afficher la liste
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "liste";

        try {
            switch (action) {
                case "nouveau" -> {
                    req.getRequestDispatcher("/jsp/etudiants-form.jsp")
                            .forward(req, resp);
                }
                case "supprimer" -> {
                    String num = req.getParameter("num");
                    dao.supprimer(num);
                    resp.sendRedirect("etudiants");
                }
                case "editer" -> {
                    String num = req.getParameter("num");
                    Etudiant e = dao.trouverParId(num);
                    req.setAttribute("etudiant", e);
                    req.getRequestDispatcher("/jsp/etudiants-form.jsp")
                            .forward(req, resp);
                }
                case "rechercher" -> {
                    String motCle = req.getParameter("q");
                    List<Etudiant> resultats = dao.rechercher(motCle);
                    req.setAttribute("etudiants", resultats);
                    req.setAttribute("recherche", motCle);
                    req.setAttribute("effectifs", dao.effectifParNiveau());
                    req.getRequestDispatcher("/jsp/etudiants.jsp")
                            .forward(req, resp);
                }
                default -> {
                    List<Etudiant> liste = dao.listerTous();
                    req.setAttribute("etudiants", liste);
                    req.setAttribute("effectifs", dao.effectifParNiveau());
                    req.getRequestDispatcher("/jsp/etudiants.jsp")
                            .forward(req, resp);
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Ajouter ou modifier
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        Etudiant e = new Etudiant(
                req.getParameter("numEtudiant"),
                req.getParameter("nom"),
                req.getParameter("prenoms"),
                req.getParameter("niveau"),
                req.getParameter("adrEmail")
        );

        try {
            if ("modifier".equals(action)) {
                dao.modifier(e);
            } else {
                dao.ajouter(e);
            }
            resp.sendRedirect("etudiants");
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }
}
