<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.gestionqcm.model.Etudiant" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Résultat</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5" style="max-width:500px">
    <div class="card p-4 shadow text-center">

        <%
            Etudiant etudiant = (Etudiant) request.getAttribute("etudiant");
            int score         = (int)     request.getAttribute("score");
            int total         = (int)     request.getAttribute("total");
            boolean emailOk   = (boolean) request.getAttribute("emailEnvoye");
            String emailDest  = (String)  request.getAttribute("emailDest");
            String mention    = score >= 8 ? "🎉 Excellent !" :
                                score >= 5 ? "👍 Passable"    : "😕 Insuffisant";
        %>

        <h3 class="mb-3">📊 Résultat de l'Examen</h3>
        <p>Étudiant : <strong><%= etudiant.getNom() %> <%= etudiant.getPrenoms() %></strong></p>

        <div class="display-4 fw-bold
            <%= score >= 8 ? "text-success" : score >= 5 ? "text-warning" : "text-danger" %>">
            <%= score %> / <%= total %>
        </div>
        <p class="mt-2 fs-5"><%= mention %></p>

        <a href="${pageContext.request.contextPath}/"
           class="btn btn-secondary mt-3">⬅ Accueil</a>
    </div>
</div>

<!-- Boîte de dialogue email -->
<div class="modal fade" id="emailModal" tabindex="-1" data-bs-backdrop="static">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header
                <%= emailOk ? "bg-success text-white" : "bg-danger text-white" %>">
                <h5 class="modal-title">
                    <%= emailOk ? "✅ Email envoyé" : "❌ Échec de l'envoi" %>
                </h5>
            </div>
            <div class="modal-body text-center">
                <% if (emailOk) { %>
                    <p>Le procès verbal de votre note a été envoyé avec succès à :</p>
                    <p><strong><%= emailDest %></strong></p>
                    <p class="text-muted small">Vérifiez aussi vos spams si vous ne le trouvez pas.</p>
                <% } else { %>
                    <p>L'envoi du procès verbal à <strong><%= emailDest %></strong> a échoué.</p>
                    <p class="text-muted small">Votre note a bien été enregistrée en base de données.</p>
                <% } %>
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-secondary"
                        data-bs-dismiss="modal">Fermer</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Afficher la modale automatiquement au chargement de la page
    window.addEventListener('load', function () {
        new bootstrap.Modal(document.getElementById('emailModal')).show();
    });
</script>
</body>
</html>