<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion QCM</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h1 class="text-center mb-5">🎓 Gestion des Questionnaires</h1>

    <div class="row justify-content-center gap-4">

        <!-- Espace Admin -->
        <div class="col-md-5 card p-4 shadow">
            <h3 class="text-center mb-4">👨‍🏫 Espace Administrateur</h3>
            <div class="d-grid gap-2">
                <a href="${pageContext.request.contextPath}/etudiants"
                   class="btn btn-primary btn-lg">👨‍🎓 Gestion Étudiants</a>
                <a href="${pageContext.request.contextPath}/qcm"
                   class="btn btn-info btn-lg text-white">📝 Gestion QCM</a>
                <a href="${pageContext.request.contextPath}/notes"
                   class="btn btn-secondary btn-lg">📊 Liste des Notes</a>
                <a href="${pageContext.request.contextPath}/classement"
                   class="btn btn-warning btn-lg">🏆 Classement</a>
            </div>
        </div>

        <!-- Espace Étudiant -->
        <div class="col-md-5 card p-4 shadow">
            <h3 class="text-center mb-4">👨‍🎓 Espace Étudiant</h3>
            <p class="text-muted text-center">
                Saisis ton numéro étudiant pour commencer l'examen.
            </p>
            <div class="d-grid gap-2">
                <a href="${pageContext.request.contextPath}/examen"
                   class="btn btn-success btn-lg">📋 Passer l'Examen</a>
            </div>
        </div>

    </div>
</div>
</body>
</html>
