<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des QCM</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light">
<div class="container mt-4">
    <h2 class="mb-4"><i class="bi bi-journal-text"></i> Liste des QCM</h2>

    <a href="${pageContext.request.contextPath}/qcm?action=nouveau"
       class="btn btn-success mb-3">
        <i class="bi bi-plus-circle-fill"></i> Ajouter une question
    </a>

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
                           class="btn btn-sm btn-warning">
                            <i class="bi bi-pencil-fill"></i>
                        </a>
                        <%-- Bouton qui ouvre la modale, stocke num+question dans des data attributes --%>
                        <button type="button"
                                class="btn btn-sm btn-danger btn-supprimer-qcm"
                                data-num="${q.numQuest}"
                                data-question="${q.question}"
                                data-bs-toggle="modal"
                                data-bs-target="#modalSupprimerQcm">
                            <i class="bi bi-trash3-fill"></i>
                        </button>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty qcms}">
                <tr><td colspan="8" class="text-center text-muted">Aucune question.</td></tr>
            </c:if>
        </tbody>
    </table>

    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary">
        <i class="bi bi-arrow-left-circle-fill"></i> Accueil
    </a>
</div>

<%-- ══════════════ MODALE CONFIRMATION SUPPRESSION ══════════════ --%>
<div class="modal fade" id="modalSupprimerQcm" tabindex="-1"
     aria-labelledby="modalSupprimerQcmLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title" id="modalSupprimerQcmLabel">
                    <i class="bi bi-exclamation-triangle-fill"></i> Confirmer la suppression
                </h5>
                <button type="button" class="btn-close btn-close-white"
                        data-bs-dismiss="modal" aria-label="Fermer"></button>
            </div>
            <div class="modal-body">
                <p>Vous êtes sur le point de supprimer la question :</p>
                <p class="fw-bold text-danger fst-italic" id="questionASupprimer"></p>
                <p class="text-muted small">Cette action est <strong>irréversible</strong>.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="bi bi-x-circle-fill"></i> Annuler
                </button>
                <a id="lienSupprimerQcm" href="#" class="btn btn-danger">
                    <i class="bi bi-trash3-fill"></i> Oui, supprimer
                </a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Quand on clique sur un bouton supprimer, on remplit la modale dynamiquement
    document.querySelectorAll('.btn-supprimer-qcm').forEach(function(btn) {
        btn.addEventListener('click', function() {
            const num      = this.dataset.num;
            const question = this.dataset.question;
            const base     = '${pageContext.request.contextPath}';

            document.getElementById('questionASupprimer').textContent = question;
            document.getElementById('lienSupprimerQcm').href =
                base + '/qcm?action=supprimer&num=' + encodeURIComponent(num);
        });
    });
</script>
</body>
</html>