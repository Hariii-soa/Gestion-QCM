<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des QCM</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4">
    <h2 class="mb-4">📝 Liste des QCM</h2>

    <a href="${pageContext.request.contextPath}/qcm?action=nouveau"
       class="btn btn-success mb-3">➕ Ajouter une question</a>

    <table class="table table-bordered table-hover bg-white">
        <thead class="table-dark">
            <tr>
                <th>#</th>
                <th>Question</th>
                <th>Réponse 1</th>
                <th>Réponse 2</th>
                <th>Réponse 3</th>
                <th>Réponse 4</th>
                <th>Bonne</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="q" items="${qcms}">
                <tr>
                    <td>${q.numQuest}</td>
                    <td>${q.question}</td>
                    <td>${q.reponse1}</td>
                    <td>${q.reponse2}</td>
                    <td>${q.reponse3}</td>
                    <td>${q.reponse4}</td>
                    <td><span class="badge bg-success">Réponse ${q.bonneReponse}</span></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/qcm?action=editer&num=${q.numQuest}"
                           class="btn btn-sm btn-warning">✏️</a>
                        <a href="${pageContext.request.contextPath}/qcm?action=supprimer&num=${q.numQuest}"
                           class="btn btn-sm btn-danger"
                           onclick="return confirm('Supprimer cette question ?')">🗑️</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty qcms}">
                <tr><td colspan="8" class="text-center text-muted">Aucune question.</td></tr>
            </c:if>
        </tbody>
    </table>
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">⬅️ Accueil</a>
</div>
</body>
</html>
