<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${empty qcm ? 'Ajouter' : 'Modifier'} une question</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4" style="max-width: 700px;">
    <h2>${empty qcm ? '➕ Ajouter' : '✏️ Modifier'} une question QCM</h2>

    <form action="${pageContext.request.contextPath}/qcm" method="post" class="card p-4 mt-3 bg-white">
        <input type="hidden" name="action" value="${empty qcm ? 'ajouter' : 'modifier'}">
        <c:if test="${not empty qcm}">
            <input type="hidden" name="numQuest" value="${qcm.numQuest}">
        </c:if>

        <div class="mb-3">
            <label class="form-label fw-bold">Question</label>
            <textarea name="question" class="form-control" rows="3" required>${qcm.question}</textarea>
        </div>

        <div class="mb-2">
            <label class="form-label">Réponse 1</label>
            <input type="text" name="reponse1" class="form-control" value="${qcm.reponse1}" required>
        </div>
        <div class="mb-2">
            <label class="form-label">Réponse 2</label>
            <input type="text" name="reponse2" class="form-control" value="${qcm.reponse2}" required>
        </div>
        <div class="mb-2">
            <label class="form-label">Réponse 3</label>
            <input type="text" name="reponse3" class="form-control" value="${qcm.reponse3}" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Réponse 4</label>
            <input type="text" name="reponse4" class="form-control" value="${qcm.reponse4}" required>
        </div>

        <div class="mb-3">
            <label class="form-label fw-bold">Bonne réponse</label>
            <select name="bonneReponse" class="form-select" required>
                <c:forEach begin="1" end="4" var="i">
                    <option value="${i}" ${qcm.bonneReponse == i ? 'selected' : ''}>
                        Réponse ${i}
                    </option>
                </c:forEach>
            </select>
        </div>

        <div class="d-flex gap-2">
            <button type="submit" class="btn btn-primary">💾 Enregistrer</button>
            <a href="${pageContext.request.contextPath}/qcm" class="btn btn-secondary">Annuler</a>
        </div>
    </form>
</div>
</body>
</html>
