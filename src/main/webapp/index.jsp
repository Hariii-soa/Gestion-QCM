<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion QCM</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 2rem;
        }

        .cards-wrapper {
            display: flex;
            gap: 2rem;
            justify-content: center;
            align-items: stretch;
            flex-wrap: wrap;
        }

        .home-card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 8px 30px rgba(129, 101, 124, 0.12);
            padding: 2rem;
            width: 300px;
        }

        .home-card h3 {
            color: #81657C;
            font-weight: 600;
            text-align: center;
            margin-bottom: 1.5rem;
        }

        .home-card p {
            color: #9e8899;
            text-align: center;
            font-size: 0.9rem;
            margin-bottom: 1.2rem;
        }

        .divider {
            width: 1px;
            background: #e8dce6;
            align-self: stretch;
        }

        @media (max-width: 700px) {
            .divider { display: none; }
            .home-card { width: 100%; }
        }
    </style>
</head>
<body>

    <h1 class="mb-4" style="color:#81657C;font-weight:700">
        🎓 Gestion des Questionnaires
    </h1>

    <div class="cards-wrapper">

        <!-- Espace Admin -->
        <div class="home-card">
            <h3>🧑‍💼 Espace Administrateur</h3>
            <a href="${pageContext.request.contextPath}/etudiants"
               class="btn btn-primary w-100 mb-2">
                👨‍🎓 Gestion Étudiants
            </a>
            <a href="${pageContext.request.contextPath}/qcm"
               class="btn btn-primary w-100 mb-2">
                📝 Gestion QCM
            </a>
            <a href="${pageContext.request.contextPath}/notes"
               class="btn btn-info w-100 mb-2">
                📊 Liste des Notes
            </a>
            <a href="${pageContext.request.contextPath}/classement"
               class="btn btn-outline-primary w-100">
                🏆 Classement
            </a>
        </div>

        <div class="divider"></div>

        <!-- Espace Étudiant -->
        <div class="home-card">
            <h3>👨‍🎓 Espace Étudiant</h3>
            <p>Saisis ton numéro étudiant pour commencer l'examen.</p>
            <a href="${pageContext.request.contextPath}/examen"
               class="btn btn-primary w-100">
                📋 Passer l'Examen
            </a>
        </div>

    </div>

</body>
</html>