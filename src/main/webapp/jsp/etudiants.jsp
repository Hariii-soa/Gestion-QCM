<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Étudiants</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4">

    <h2 class="mb-4">📋 Liste des Étudiants</h2>

    <form action="${pageContext.request.contextPath}/etudiants" method="get" class="d-flex mb-3 gap-2">
        <input type="hidden" name="action" value="rechercher">
        <input type="text" name="q" class="form-control"
               placeholder="Rechercher par numéro ou nom..."
               value="${recherche}">
        <button class="btn btn-outline-primary">🔍 Chercher</button>
        <a href="${pageContext.request.contextPath}/etudiants" class="btn btn-outline-secondary">Réinitialiser</a>
    </form>

    <a href="${pageContext.request.contextPath}/etudiants?action=nouveau" class="btn btn-success mb-3">
        ➕ Ajouter un étudiant
    </a>

    <table class="table table-bordered table-hover bg-white">
        <thead class="table-dark">
            <tr>
                <th>Numéro</th>
                <th>Nom</th>
                <th>Prénoms</th>
                <th>Niveau</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="e" items="${etudiants}">
                <tr>
                    <td>${e.numEtudiant}</td>
                    <td>${e.nom}</td>
                    <td>${e.prenoms}</td>
                    <td><span class="badge bg-primary">${e.niveau}</span></td>
                    <td>${e.adrEmail}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/etudiants?action=editer&num=${e.numEtudiant}"
                           class="btn btn-sm btn-warning">✏️ Modifier</a>
                        <a href="${pageContext.request.contextPath}/etudiants?action=supprimer&num=${e.numEtudiant}"
                           class="btn btn-sm btn-danger"
                           onclick="return confirm('Supprimer cet étudiant ?')">
                           🗑️ Supprimer
                        </a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty etudiants}">
                <tr>
                    <td colspan="6" class="text-center text-muted">
                        Aucun étudiant trouvé.
                    </td>
                </tr>
            </c:if>
        </tbody>
    </table>

    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">⬅️ Accueil</a>
</div>
</body>
</html>
