<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Passer l'Examen</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5" style="max-width:450px">
    <div class="card p-4 shadow">
        <h3 class="text-center mb-4">📋 Passer l'Examen</h3>

        <% if (request.getAttribute("erreur") != null) { %>
            <div class="alert alert-danger"><%= request.getAttribute("erreur") %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/examen" method="get">
            <input type="hidden" name="action" value="commencer">
            <div class="mb-3">
                <label class="form-label">Numéro Étudiant</label>
                <input type="text" name="numEtudiant" class="form-control"
                       placeholder="Ex: 1306" required autofocus>
            </div>
            <button type="submit" class="btn btn-success w-100">
                ▶ Commencer l'Examen
            </button>
        </form>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-secondary mt-3 w-100">⬅ Accueil</a>
    </div>
</div>
</body>
</html>