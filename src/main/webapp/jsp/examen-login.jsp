<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Passer l'Examen</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-center">
<div class="container-sm">

    <div class="card p-4">
        <h3 class="text-center mb-4">📋 Passer l'Examen</h3>

        <% if (request.getAttribute("erreur") != null) { %>
            <div class="alert"
                 style="background:#fce4ec;color:#880e4f;border:1px solid #f48fb1;border-radius:10px">
                ⚠️ <%= request.getAttribute("erreur") %>
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/examen" method="get">
            <input type="hidden" name="action" value="commencer">
            <div class="mb-3">
                <label class="form-label fw-semibold">Numéro Étudiant</label>
                <input type="text" name="numEtudiant" class="form-control"
                       placeholder="Ex: 1306" required autofocus>
            </div>
            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary flex-fill">
                    ▶ Commencer l'Examen
                </button>
                <a href="${pageContext.request.contextPath}/"
                   class="btn btn-secondary flex-fill">
                    ⬅ Accueil
                </a>
            </div>
        </form>
    </div>

</div>
</div>
</body>
</html>