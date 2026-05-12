package com.gestionqcm.servlet;

import com.gestionqcm.dao.QcmDAO;
import com.gestionqcm.model.QCM;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/qcm")
public class QcmServlet extends HttpServlet {

    private QcmDAO dao = new QcmDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "liste";

        try {
            switch (action) {
                case "nouveau" -> {
                    req.getRequestDispatcher("/jsp/qcms-form.jsp").forward(req, resp);
                }
                case "editer" -> {
                    int num = Integer.parseInt(req.getParameter("num"));
                    QCM q = dao.trouverParId(num);
                    req.setAttribute("qcm", q);
                    req.getRequestDispatcher("/jsp/qcms-form.jsp").forward(req, resp);
                }
                case "supprimer" -> {
                    int num = Integer.parseInt(req.getParameter("num"));
                    dao.supprimer(num);
                    resp.sendRedirect(req.getContextPath() + "/qcm");
                }
                default -> {
                    req.setAttribute("qcms", dao.listerTous());
                    req.getRequestDispatcher("/jsp/qcms.jsp").forward(req, resp);
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        QCM q = new QCM();
        if ("modifier".equals(action)) {
            q.setNumQuest(Integer.parseInt(req.getParameter("numQuest")));
        }
        q.setQuestion(req.getParameter("question"));
        q.setReponse1(req.getParameter("reponse1"));
        q.setReponse2(req.getParameter("reponse2"));
        q.setReponse3(req.getParameter("reponse3"));
        q.setReponse4(req.getParameter("reponse4"));
        q.setBonneReponse(Integer.parseInt(req.getParameter("bonneReponse")));

        try {
            if ("modifier".equals(action)) {
                dao.modifier(q);
            } else {
                dao.ajouter(q);
            }
            resp.sendRedirect(req.getContextPath() + "/qcm");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}