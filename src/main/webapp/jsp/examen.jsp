<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.gestionqcm.model.QCM, com.gestionqcm.model.Etudiant" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Examen QCM</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light">
<div class="container mt-4" style="max-width:750px">

    <%
        Etudiant etudiant = (Etudiant) session.getAttribute("etudiant");
        List<QCM> questions = (List<QCM>) session.getAttribute("questions");
    %>

    <h3 class="mb-1">📝 Examen QCM</h3>
    <p class="text-muted mb-4">
        Étudiant : <strong><%= etudiant.getNom() %> <%= etudiant.getPrenoms() %></strong>
    </p>

    <form action="${pageContext.request.contextPath}/examen" method="post">

        <% int i = 1; for (QCM q : questions) { %>
        <div class="card mb-3 shadow-sm">
            <div class="card-body">
                <p class="fw-bold">Question <%= i++ %> : <%= q.getQuestion() %></p>
                <div class="form-check">
                    <input class="form-check-input" type="radio"
                           name="rep_<%= q.getNumQuest() %>" value="1" required>
                    <label class="form-check-label"><%= q.getReponse1() %></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio"
                           name="rep_<%= q.getNumQuest() %>" value="2">
                    <label class="form-check-label"><%= q.getReponse2() %></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio"
                           name="rep_<%= q.getNumQuest() %>" value="3">
                    <label class="form-check-label"><%= q.getReponse3() %></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio"
                           name="rep_<%= q.getNumQuest() %>" value="4">
                    <label class="form-check-label"><%= q.getReponse4() %></label>
                </div>
            </div>
        </div>
        <% } %>

        <button type="submit" class="btn btn-primary w-100 mb-4">
            ✅ Soumettre mes réponses
        </button>
    </form>
</div>
</body>
</html>