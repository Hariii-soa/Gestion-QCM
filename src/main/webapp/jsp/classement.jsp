<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Classement</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h3 class="mb-4">🏆 Classement des Étudiants</h3>

    <%
        List<Object[]> classement = (List<Object[]>) request.getAttribute("classement");
    %>

    <% if (classement.isEmpty()) { %>
        <div class="alert alert-info">Aucun résultat disponible.</div>
    <% } else { %>
    <table class="table table-bordered table-hover">
        <thead class="table-dark">
            <tr>
                <th>#</th>
                <th>Numéro</th>
                <th>Nom</th>
                <th>Prénoms</th>
                <th>Niveau</th>
                <th>Meilleure Note</th>
                <th>Passages</th>
            </tr>
        </thead>
        <tbody>
        <%
            int rang = 1;
            for (Object[] row : classement) {
                int note = (int) row[4];
                String medallle = rang == 1 ? "🥇" : rang == 2 ? "🥈" : rang == 3 ? "🥉" : rang + ".";
                String couleur  = note >= 8 ? "success" : note >= 5 ? "warning" : "danger";
        %>
            <tr>
                <td class="fw-bold"><%= medallle %></td>
                <td><%= row[0] %></td>
                <td><%= row[1] %></td>
                <td><%= row[2] %></td>
                <td><span class="badge bg-primary"><%= row[3] %></span></td>
                <td><span class="badge bg-<%= couleur %>"><%= note %> / 10</span></td>
                <td><small class="text-muted"><%= row[5] %> passage(s)</small></td>
            </tr>
        <% rang++; } %>
        </tbody>
    </table>
    <% } %>

    <a href="${pageContext.request.contextPath}/"
       class="btn btn-secondary mt-2">⬅ Accueil</a>
</div>
</body>
</html>