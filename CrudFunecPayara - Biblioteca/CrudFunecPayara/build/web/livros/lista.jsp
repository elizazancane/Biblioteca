<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, MODEL.LivroMODEL" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Livros</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/navbar.jsp"/>
    <div class="container">

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4><i class="bi bi-book-fill"></i> Livros</h4>
            <a href="${pageContext.request.contextPath}/livros?acao=novo" class="btn btn-success">+ Novo Livro</a>
        </div>

        <% String msg = request.getParameter("msg"); %>
        <% if ("cadastrado".equals(msg)) { %><div class="alert alert-success">Livro cadastrado com sucesso!</div><% } %>
        <% if ("atualizado".equals(msg)) { %><div class="alert alert-success">Livro atualizado com sucesso!</div><% } %>
        <% if ("excluido".equals(msg)) { %><div class="alert alert-warning">Livro excluído.</div><% } %>
        <% if (request.getAttribute("erro") != null) { %><div class="alert alert-danger"><%= request.getAttribute("erro") %></div><% } %>

        <div class="table-responsive">
            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Autor</th>
                        <th>Categoria</th>
                        <th>Faixa Etária</th>
                        <th>Ano</th>
                        <th>Quantidade</th>
                        <th>Editar</th>
                        <th>Excluir</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<LivroMODEL> livros = (List<LivroMODEL>) request.getAttribute("livros");
                        if (livros != null && !livros.isEmpty()) {
                            for (LivroMODEL l : livros) {
                    %>
                    <tr>
                        <td><%= l.getIdLivro() %></td>
                        <td><%= l.getNome() %></td>
                        <td><%= l.getAutor() %></td>
                        <td><%= l.getCategoria() != null ? l.getCategoria() : "-" %></td>
                        <td><%= l.getFaixaEtaria() %></td>
                        <td><%= l.getAnoPublicacao() > 0 ? l.getAnoPublicacao() : "-" %></td>
                        <td>
                            <span class="badge <%= l.getQuantidade() > 0 ? "bg-success" : "bg-danger" %>">
                                <%= l.getQuantidade() %>
                            </span>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/livros?acao=editar&id=<%= l.getIdLivro() %>"
                                class="btn btn-sm btn-warning d-inline-flex align-items-center gap-1">
                                <i class="bi bi-pencil-square"></i>
                                Editar
                            </a>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/livros?acao=excluir&id=<%= l.getIdLivro() %>"
                               class="btn btn-sm btn-danger d-inline-flex align-items-center gap-1"
                               onclick="return confirm('Excluir este livro?')">
                                <i class="bi bi-trash-fill"></i>
                                Excluir
                            </a>
                        </td>
                    </tr>
                    <%  }
                        } else { %>
                    <tr><td colspan="9" class="text-center text-muted py-3">Nenhum livro cadastrado.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
