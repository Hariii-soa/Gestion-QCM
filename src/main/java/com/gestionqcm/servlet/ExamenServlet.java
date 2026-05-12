package com.gestionqcm.servlet;

import com.gestionqcm.dao.EtudiantDAO;
import com.gestionqcm.dao.ExamenDAO;
import com.gestionqcm.dao.QcmDAO;
import com.gestionqcm.model.Etudiant;
import com.gestionqcm.model.Examen;
import com.gestionqcm.model.QCM;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.gestionqcm.util.EmailService;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/examen")
public class ExamenServlet extends HttpServlet {

    private final QcmDAO qcmDAO = new QcmDAO();
    private final EtudiantDAO etudiantDAO = new EtudiantDAO();
    private final ExamenDAO examenDAO = new ExamenDAO();

    // GET : afficher le formulaire ou les questions
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        // Étape 1 : formulaire de saisie du numéro étudiant
        if (action == null) {
            req.getRequestDispatcher("/jsp/examen-login.jsp").forward(req, resp);
            return;
        }

        // Étape 2 : charger les 10 questions en session
        if ("commencer".equals(action)) {
            String numEtudiant = req.getParameter("numEtudiant");
            try {
                Etudiant etudiant = etudiantDAO.trouverParId(numEtudiant);
                if (etudiant == null) {
                    req.setAttribute("erreur", "Numéro étudiant introuvable.");
                    req.getRequestDispatcher("/jsp/examen-login.jsp").forward(req, resp);
                    return;
                }
                List<QCM> questions = qcmDAO.dixQuestionsAleatoires();
                HttpSession session = req.getSession();
                session.setAttribute("etudiant", etudiant);
                session.setAttribute("questions", questions);
                req.getRequestDispatcher("/jsp/examen.jsp").forward(req, resp);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }

    // POST : soumettre les réponses et calculer la note
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();

        Etudiant etudiant = (Etudiant) session.getAttribute("etudiant");
        @SuppressWarnings("unchecked")
        List<QCM> questions = (List<QCM>) session.getAttribute("questions");

        if (etudiant == null || questions == null) {
            resp.sendRedirect(req.getContextPath() + "/examen");
            return;
        }

        // Calcul de la note
        int score = 0;
        for (QCM q : questions) {
            String reponse = req.getParameter("rep_" + q.getNumQuest());
            if (reponse != null && Integer.parseInt(reponse) == q.getBonneReponse()) {
                score++;
            }
        }

        String anneeUniv = "2025-2026";

        // Insertion en base + envoi email
        boolean emailEnvoye = false;
        try {
            Examen examen = new Examen(etudiant.getNumEtudiant(), anneeUniv, score);
            examenDAO.inserer(examen);

            // Envoi email synchrone pour récupérer le statut
            emailEnvoye = EmailService.envoyerNote(
                    etudiant.getAdrEmail(),
                    etudiant.getNom() + " " + etudiant.getPrenoms(),
                    score,
                    questions.size(),
                    anneeUniv
            );

        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // Nettoyer la session
        session.removeAttribute("questions");

        // Passer le résultat à la JSP
        req.setAttribute("etudiant", etudiant);
        req.setAttribute("score", score);
        req.setAttribute("total", questions.size());
        req.setAttribute("emailEnvoye", emailEnvoye);
        req.setAttribute("emailDest", etudiant.getAdrEmail());
        req.getRequestDispatcher("/jsp/examen-resultat.jsp").forward(req, resp);
    }
}