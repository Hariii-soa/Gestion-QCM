<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${empty etudiant ? 'Ajouter' : 'Modifier'} un étudiant</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4" style="max-width: 600px;">

    <h2>${empty etudiant ? '➕ Ajouter' : '✏️ Modifier'} un étudiant</h2>

    <form action="${pageContext.request.contextPath}/etudiants" method="post" class="card p-4 mt-3 bg-white">
        <input type="hidden" name="action"
               value="${empty etudiant ? 'ajouter' : 'modifier'}">

        <div class="mb-3">
            <label class="form-label">Numéro étudiant</label>
            <input type="text" name="numEtudiant" class="form-control"
                   value="${etudiant.numEtudiant}"
                   ${not empty etudiant ? 'readonly' : ''} required>
        </div>

        <div class="mb-3">
            <label class="form-label">Nom</label>
            <input type="text" name="nom" class="form-control"
                   value="${etudiant.nom}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Prénoms</label>
            <input type="text" name="prenoms" class="form-control"
                   value="${etudiant.prenoms}">
        </div>

        <div class="mb-3">
            <label class="form-label">Niveau</label>
            <select name="niveau" class="form-select" required>
                <c:forEach var="n" items="${['L1','L2','L3','M1','M2']}">
                    <option value="${n}"
                        ${etudiant.niveau == n ? 'selected' : ''}>${n}</option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="adrEmail" class="form-control"
                   value="${etudiant.adrEmail}">
        </div>

        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary">💾 Enregistrer</button>
            <a href="${pageContext.request.contextPath}/etudiants" class="btn btn-secondary">Annuler</a>
        </div>
    </form>

</div>
</body>
</html>
