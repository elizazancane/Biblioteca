<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="MODEL.UsuarioMODEL, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Usuário</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="/navbar.jsp"/>
    <div class="container" style="max-width:600px">

        <%
            UsuarioMODEL usuario = (UsuarioMODEL) request.getAttribute("usuario");
            boolean editando = usuario != null;
            String acaoForm = editando ? "atualizar" : "salvar";
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        %>

        <div class="card p-4">
            <h4 class="mb-4"><%= editando ? "✏ Editar Usuário" : "+ Novo Usuário" %></h4>

            <% if (request.getAttribute("erro") != null) { %>
                <div class="alert alert-danger"><%= request.getAttribute("erro") %></div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/usuarios">
                <input type="hidden" name="acao" value="<%= acaoForm %>">
                <% if (editando) { %>
                    <input type="hidden" name="idUsuario" value="<%= usuario.getIdUsuario() %>">
                <% } %>

                <div class="mb-3">
                    <label class="form-label">Nome *</label>
                    <input type="text" name="nome" class="form-control" required maxlength="150"
                           value="<%= editando ? usuario.getNome() : "" %>">
                </div>
                <div class="mb-3">
                    <label class="form-label">E-mail</label>
                    <input type="email" name="email" class="form-control" maxlength="100"
                           value="<%= editando && usuario.getEmail() != null ? usuario.getEmail() : "" %>">
                </div>
                <div class="mb-3">
                    <label class="form-label">Senha *</label>
                    <input type="password" name="senha" class="form-control" required maxlength="255"
                           value="<%= editando ? usuario.getSenha() : "" %>">
                </div>
                <div class="mb-3">
                    <label class="form-label">Data de Nascimento *</label>
                    <input type="date" name="dataNascimento" class="form-control" required
                           value="<%= editando && usuario.getDataNascimento() != null ? sdf.format(usuario.getDataNascimento()) : "" %>">
                </div>
                <div class="mb-4">
                    <label class="form-label">Status *</label>
                    <select name="status" class="form-select" required>
                        <option value="ativo"   <%= editando && "ativo".equals(usuario.getStatus())   ? "selected" : "" %>>Ativo</option>
                        <option value="inativo" <%= editando && "inativo".equals(usuario.getStatus()) ? "selected" : "" %>>Inativo</option>
                    </select>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary px-4">Salvar</button>
                    <a href="${pageContext.request.contextPath}/usuarios?acao=listar" class="btn btn-secondary px-4">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
