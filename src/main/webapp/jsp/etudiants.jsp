<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Étudiants</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light">
<div class="container mt-4">

    <h2 class="mb-4"><i class="bi bi-people-fill"></i> Liste des Étudiants</h2>

    <form action="${pageContext.request.contextPath}/etudiants" method="get" class="d-flex mb-3 gap-2">
        <input type="hidden" name="action" value="rechercher">
        <input type="text" name="q" class="form-control"
               placeholder="Rechercher par numéro ou nom..."
               value="${recherche}">
        <button class="btn btn-info"><i class="bi bi-search"></i> Chercher</button>
        <a href="${pageContext.request.contextPath}/etudiants" class="btn btn-secondary">
            <i class="bi bi-arrow-counterclockwise"></i> Réinitialiser
        </a>
    </form>

    <a href="${pageContext.request.contextPath}/etudiants?action=nouveau" class="btn btn-success mb-3">
        <i class="bi bi-person-plus-fill"></i> Ajouter un étudiant
    </a>

    <%@ page import="java.util.Map" %>
    <%
        Map<String, Integer> effectifs =
            (Map<String, Integer>) request.getAttribute("effectifs");
    %>
    <div class="d-flex flex-wrap gap-2 mb-3">
        <% if (effectifs != null) {
            for (Map.Entry<String, Integer> entry : effectifs.entrySet()) { %>
            <span class="badge fs-6"
                  style="background:#7b1fa2;padding:0.5rem 1rem;border-radius:10px">
                <%= entry.getKey() %> :
                <strong><%= entry.getValue() %></strong> étudiant(s)
            </span>
        <% } } %>
    </div>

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
                           class="btn btn-sm btn-warning">
                            <i class="bi bi-pencil-fill"></i> Modifier
                        </a>
                        <%-- Bouton qui ouvre la modale, stocke num+nom dans des data attributes --%>
                        <button type="button"
                                class="btn btn-sm btn-danger btn-supprimer-etudiant"
                                data-num="${e.numEtudiant}"
                                data-nom="${e.nom} ${e.prenoms}"
                                data-bs-toggle="modal"
                                data-bs-target="#modalSupprimerEtudiant">
                            <i class="bi bi-trash3-fill"></i> Supprimer
                        </button>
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

    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">
        <i class="bi bi-arrow-left-circle-fill"></i> Accueil
    </a>
</div>

<%-- ══════════════ MODALE CONFIRMATION SUPPRESSION ══════════════ --%>
<div class="modal fade" id="modalSupprimerEtudiant" tabindex="-1"
     aria-labelledby="modalSupprimerEtudiantLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title" id="modalSupprimerEtudiantLabel">
                    <i class="bi bi-exclamation-triangle-fill"></i> Confirmer la suppression
                </h5>
                <button type="button" class="btn-close btn-close-white"
                        data-bs-dismiss="modal" aria-label="Fermer"></button>
            </div>
            <div class="modal-body">
                <p>Vous êtes sur le point de supprimer l'étudiant :</p>
                <p class="fw-bold fs-5 text-danger" id="nomEtudiantASupprimer"></p>
                <p class="text-muted small">Cette action est <strong>irréversible</strong>.
                   Toutes les notes associées seront également supprimées.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle-fill"></i> Annuler
                </button>
                <a id="lienSupprimerEtudiant" href="#" class="btn btn-danger">
                    <i class="bi bi-trash3-fill"></i> Oui, supprimer
                </a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Quand on clique sur un bouton supprimer, on remplit la modale dynamiquement
    document.querySelectorAll('.btn-supprimer-etudiant').forEach(function(btn) {
        btn.addEventListener('click', function() {
            const num  = this.dataset.num;
            const nom  = this.dataset.nom;
            const base = '${pageContext.request.contextPath}';

            document.getElementById('nomEtudiantASupprimer').textContent = nom;
            document.getElementById('lienSupprimerEtudiant').href =
                base + '/etudiants?action=supprimer&num=' + encodeURIComponent(num);
        });
    });
</script>
</body>
</html>