<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, MODEL.UsuarioMODEL, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Usuários</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/navbar.jsp"/>
    <div class="container">

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4><i class="bi bi-person-fill"></i> Usuários</h4>
            <a href="${pageContext.request.contextPath}/usuarios?acao=novo" class="btn btn-success">+ Novo Usuário</a>
        </div>

        <% String msg = request.getParameter("msg"); %>
        <% if ("cadastrado".equals(msg)) { %><div class="alert alert-success">Usuário cadastrado com sucesso!</div><% } %>
        <% if ("atualizado".equals(msg)) { %><div class="alert alert-success">Usuário atualizado com sucesso!</div><% } %>
        <% if ("excluido".equals(msg)) { %><div class="alert alert-warning">Usuário excluído.</div><% } %>
        <% if (request.getAttribute("erro") != null) { %><div class="alert alert-danger"><%= request.getAttribute("erro") %></div><% } %>

        <div class="table-responsive">
            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>E-mail</th>
                        <th>Nascimento</th>
                        <th>Status</th>
                        <th>Editar</th>
                        <th>Excluir</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<UsuarioMODEL> usuarios = (List<UsuarioMODEL>) request.getAttribute("usuarios");
                        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                        if (usuarios != null && !usuarios.isEmpty()) {
                            for (UsuarioMODEL u : usuarios) {
                    %>
                    <tr>
                        <td><%= u.getIdUsuario() %></td>
                        <td><%= u.getNome() %></td>
                        <td><%= u.getEmail() != null ? u.getEmail() : "-" %></td>
                        <td><%= u.getDataNascimento() != null ? sdf.format(u.getDataNascimento()) : "-" %></td>
                        <td>
                            <span class="badge <%= "ativo".equals(u.getStatus()) ? "bg-success" : "bg-secondary" %>">
                                <%= u.getStatus() %>
                            </span>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/usuarios?acao=editar&id=<%= u.getIdUsuario() %>"
                               class="btn btn-sm btn-warning d-inline-flex align-items-center gap-1">
                                <i class="bi bi-pencil-square"></i>
                                Editar
                            </a>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/usuarios?acao=excluir&id=<%= u.getIdUsuario() %>"
                               class="btn btn-sm btn-danger d-inline-flex align-items-center gap-1"
                               onclick="return confirm('Excluir este usuário?')">
                                <i class="bi bi-trash-fill"></i>
                                Excluir
                            </a>
                        </td>
                    </tr>
                    <%  }
                        } else { %>
                    <tr><td colspan="7" class="text-center text-muted py-3">Nenhum usuário cadastrado.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
