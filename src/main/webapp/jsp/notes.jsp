<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des Notes</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet"
              href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h3 class="mb-4">📊 Liste des Notes</h3>

    <%
        List<Object[]> notes = (List<Object[]>) request.getAttribute("notes");
    %>

    <% if (notes.isEmpty()) { %>
        <div class="alert alert-info">Aucun examen passé pour le moment.</div>
    <% } else { %>
    <table class="table table-bordered table-hover">
        <thead class="table-dark">
            <tr>
                <th>Numéro</th>
                <th>Nom</th>
                <th>Prénoms</th>
                <th>Niveau</th>
                <th>Année Univ.</th>
                <th>Note /10</th>
            </tr>
        </thead>
        <tbody>
        <% for (Object[] row : notes) { %>
            <tr>
                <td><%= row[0] %></td>
                <td><%= row[1] %></td>
                <td><%= row[2] %></td>
                <td><span class="badge bg-primary"><%= row[3] %></span></td>
                <td><%= row[4] %></td>
                <td>
                    <%
                        int note = (int) row[5];
                        String couleur = note >= 8 ? "success" : note >= 5 ? "warning" : "danger";
                    %>
                    <span class="badge bg-<%= couleur %>"><%= note %> / 10</span>
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>
    <% } %>

    <a href="${pageContext.request.contextPath}/"
       class="btn btn-secondary mt-2">⬅ Accueil</a>
</div>
</body>
</html>