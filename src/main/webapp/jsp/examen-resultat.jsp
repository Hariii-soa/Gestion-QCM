<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.gestionqcm.model.Etudiant" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Résultat de l'Examen</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="page-center">

    <%
        Etudiant etudiant = (Etudiant) request.getAttribute("etudiant");
        int score         = (int)     request.getAttribute("score");
        int total         = (int)     request.getAttribute("total");
        boolean emailOk   = (boolean) request.getAttribute("emailEnvoye");
        String emailDest  = (String)  request.getAttribute("emailDest");
        String mention    = score >= 8 ? "🎉 Excellent !" :
                            score >= 5 ? "👍 Passable"    : "😕 Insuffisant";
        String couleur    = score >= 8 ? "#2e7d32" :
                            score >= 5 ? "#f57f17" : "#c62828";
    %>

    <div class="container-sm card p-4 text-center">
        <h3 class="mb-3">📊 Résultat de l'Examen</h3>
        <p class="text-muted">
            Étudiant : <strong><%= etudiant.getNom() %> <%= etudiant.getPrenoms() %></strong>
        </p>

        <div class="display-4 fw-bold my-3" style="color:<%= couleur %>">
            <%= score %> / <%= total %>
        </div>
        <p class="fs-5 mb-4"><%= mention %></p>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-secondary w-100">⬅ Accueil</a>
    </div>

</div>

<!-- Modale confirmation email -->
<div class="modal fade" id="emailModal" tabindex="-1" data-bs-backdrop="static">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius:14px;overflow:hidden">
            <div class="modal-header <%= emailOk ? "bg-success" : "bg-danger" %> text-white">
                <h5 class="modal-title">
                    <%= emailOk ? "✅ Procès verbal envoyé" : "❌ Échec de l'envoi" %>
                </h5>
            </div>
            <div class="modal-body text-center py-4">
                <% if (emailOk) { %>
                    <p>Votre procès verbal a été envoyé avec succès à :</p>
                    <p><strong><%= emailDest %></strong></p>
                    <p class="text-muted small mt-2">
                        Vérifiez aussi vos spams si vous ne le trouvez pas.
                    </p>
                <% } else { %>
                    <p>L'envoi du procès verbal à</p>
                    <p><strong><%= emailDest %></strong></p>
                    <p>a échoué. Votre note est bien enregistrée.</p>
                <% } %>
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-secondary px-4"
                        data-bs-dismiss="modal">Fermer</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    window.addEventListener('load', function () {
        new bootstrap.Modal(document.getElementById('emailModal')).show();
    });
</script>
</body>
</html>