<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.gestionqcm.model.Etudiant" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Étudiant - Formulaire</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-center">
<div class="container-sm">

    <%
        Etudiant e = (Etudiant) request.getAttribute("etudiant");
        boolean isEdit = (e != null);
    %>

    <h3>
        <% if (isEdit) { %>
            <i class="bi bi-pencil-square"></i> Modifier l'étudiant
        <% } else { %>
            <i class="bi bi-person-plus-fill"></i> Ajouter un étudiant
        <% } %>
    </h3>

    <div class="card p-4">
        <form action="${pageContext.request.contextPath}/etudiants" method="post">
            <input type="hidden" name="action"
                   value="<%= isEdit ? "modifier" : "ajouter" %>">

            <div class="mb-3">
                <label class="form-label fw-semibold">Numéro étudiant</label>
                <input type="text" name="numEtudiant" class="form-control"
                       value="<%= isEdit ? e.getNumEtudiant() : "" %>"
                       placeholder="Ex : ETU-2024-001"
                       <%= isEdit ? "readonly" : "required" %>>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Nom</label>
                <input type="text" name="nom" class="form-control"
                       value="<%= isEdit ? e.getNom() : "" %>"
                       placeholder="Ex : RAKOTO"
                       required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Prénoms</label>
                <input type="text" name="prenoms" class="form-control"
                       value="<%= isEdit ? e.getPrenoms() : "" %>"
                       placeholder="Ex : Jean Pierre"
                       required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Niveau</label>
                <select name="niveau" class="form-select">
                    <% String[] niveaux = {"L1","L2","L3","M1","M2"};
                       for (String niv : niveaux) {
                           String sel = isEdit && niv.equals(e.getNiveau()) ? "selected" : "";
                    %>
                        <option value="<%= niv %>" <%= sel %>><%= niv %></option>
                    <% } %>
                </select>
            </div>
            <div class="mb-4">
                <label class="form-label fw-semibold">Email</label>
                <input type="email" name="adrEmail" class="form-control"
                       value="<%= isEdit ? e.getAdrEmail() : "" %>"
                       placeholder="Ex : jean.rakoto@gmail.com"
                       required>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-fill">
                    <i class="bi bi-floppy-fill"></i> Enregistrer
                </button>
                <a href="${pageContext.request.contextPath}/etudiants"
                   class="btn btn-secondary flex-fill">
                    <i class="bi bi-x-circle-fill"></i> Annuler
                </a>
            </div>
        </form>
    </div>

</div>
</div>
</body>
</html>