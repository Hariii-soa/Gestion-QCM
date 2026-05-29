<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.gestionqcm.model.QCM" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>QCM - Formulaire</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-center">
<div class="container-sm" style="max-width:560px">

    <%
        QCM q = (QCM) request.getAttribute("qcm");
        boolean isEdit = (q != null);
    %>

    <h3><%= isEdit ? "✏️ Modifier la question" : "➕ Ajouter une question QCM" %></h3>

    <div class="card p-4">
        <form action="${pageContext.request.contextPath}/qcm" method="post">
            <input type="hidden" name="action"
                   value="<%= isEdit ? "modifier" : "ajouter" %>">
            <% if (isEdit) { %>
                <input type="hidden" name="numQuest"
                       value="<%= q.getNumQuest() %>">
            <% } %>

            <div class="mb-3">
                <label class="form-label fw-semibold">Question</label>
                <textarea name="question" class="form-control" rows="3"
                          required><%= isEdit ? q.getQuestion() : "" %></textarea>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Réponse 1</label>
                <input type="text" name="reponse1" class="form-control"
                       value="<%= isEdit ? q.getReponse1() : "" %>" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Réponse 2</label>
                <input type="text" name="reponse2" class="form-control"
                       value="<%= isEdit ? q.getReponse2() : "" %>" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Réponse 3</label>
                <input type="text" name="reponse3" class="form-control"
                       value="<%= isEdit ? q.getReponse3() : "" %>" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Réponse 4</label>
                <input type="text" name="reponse4" class="form-control"
                       value="<%= isEdit ? q.getReponse4() : "" %>" required>
            </div>
            <div class="mb-4">
                <label class="form-label fw-semibold">Bonne réponse</label>
                <select name="bonneReponse" class="form-select">
                    <% for (int i = 1; i <= 4; i++) {
                           String sel = isEdit && q.getBonneReponse() == i ? "selected" : "";
                    %>
                        <option value="<%= i %>" <%= sel %>>Réponse <%= i %></option>
                    <% } %>
                </select>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-fill">
                    💾 Enregistrer
                </button>
                <a href="${pageContext.request.contextPath}/qcm"
                   class="btn btn-secondary flex-fill">
                    ✖ Annuler
                </a>
            </div>
        </form>
    </div>

</div>
</div>
</body>
</html>