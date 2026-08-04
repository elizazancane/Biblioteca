<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="MODEL.LivroMODEL" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Livro</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="/navbar.jsp"/>
    <div class="container" style="max-width:600px">

        <%
            LivroMODEL livro = (LivroMODEL) request.getAttribute("livro");
            boolean editando = livro != null;
            String acaoForm = editando ? "atualizar" : "salvar";
        %>

        <div class="card p-4">
            <h4 class="mb-4"><%= editando ? "✏ Editar Livro" : "+ Novo Livro" %></h4>

            <% if (request.getAttribute("erro") != null) { %>
                <div class="alert alert-danger"><%= request.getAttribute("erro") %></div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/livros">
                <input type="hidden" name="acao" value="<%= acaoForm %>">
                <% if (editando) { %>
                    <input type="hidden" name="idLivro" value="<%= livro.getIdLivro() %>">
                <% } %>

                <div class="mb-3">
                    <label class="form-label">Nome *</label>
                    <input type="text" name="nome" class="form-control" required maxlength="200"
                           value="<%= editando ? livro.getNome() : "" %>">
                </div>
                <div class="mb-3">
                    <label class="form-label">Autor *</label>
                    <input type="text" name="autor" class="form-control" required maxlength="150"
                           value="<%= editando ? livro.getAutor() : "" %>">
                </div>
                <div class="row">
                    <div class="col mb-3">
                        <label class="form-label">Quantidade *</label>
                        <input type="number" name="quantidade" class="form-control" required min="0"
                               value="<%= editando ? livro.getQuantidade() : "0" %>">
                    </div>
                    <div class="col mb-3">
                        <label class="form-label">Ano de Publicação</label>
                        <input type="number" name="anoPublicacao" class="form-control" min="1000" max="2099"
                               value="<%= editando && livro.getAnoPublicacao() > 0 ? livro.getAnoPublicacao() : "" %>">
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label">Faixa Etária *</label>
                    <select name="faixaEtaria" class="form-select" required>
                        <option value="">Selecione...</option>
                        <% String[] faixas = {"Livre", "10+", "12+", "14+", "16+", "18+"}; %>
                        <% for (String f : faixas) { %>
                            <option value="<%= f %>" <%= editando && f.equals(livro.getFaixaEtaria()) ? "selected" : "" %>><%= f %></option>
                        <% } %>
                    </select>
                </div>
                <div class="mb-4">
                    <label class="form-label">Categoria</label>
                    <input type="text" name="categoria" class="form-control" maxlength="100"
                           value="<%= editando && livro.getCategoria() != null ? livro.getCategoria() : "" %>">
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary px-4">Salvar</button>
                    <a href="${pageContext.request.contextPath}/livros?acao=listar" class="btn btn-secondary px-4">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
