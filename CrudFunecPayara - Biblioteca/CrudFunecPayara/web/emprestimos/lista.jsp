<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, MODEL.EmprestimoMODEL, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Empréstimos</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=1">
</head>
<body>
    <jsp:include page="/navbar.jsp"/>
    <div class="container my-4">

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4><i class="bi bi-arrow-down-up"></i> Empréstimos</h4>
            <a href="${pageContext.request.contextPath}/emprestimos?acao=novo" class="btn btn-success">+ Novo Empréstimo</a>
        </div>

        <% String msg = request.getParameter("msg"); %>
        <% if ("cadastrado".equals(msg)) { %><div class="alert alert-success">Empréstimo registrado com sucesso!</div><% } %>
        <% if ("devolvido".equals(msg)) { %><div class="alert alert-success">Devolução registrada com sucesso!</div><% } %>
        <% if ("excluido".equals(msg)) { %><div class="alert alert-warning">Empréstimo excluído.</div><% } %>
        <% if (request.getAttribute("erro") != null) { %><div class="alert alert-danger"><%= request.getAttribute("erro") %></div><% } %>

        <div class="table-responsive">
            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Usuário</th>
                        <th>Livro</th>
                        <th>Empréstimo</th>
                        <th>Prev. Devolução</th>
                        <th>Devolução Real</th>
                        <th>Multa</th>
                        <th>Status</th>
                        <th>Devolver</th> <th>Excluir</th>  </tr>
                </thead>
                <tbody>
                    <%
                        List<EmprestimoMODEL> emprestimos = (List<EmprestimoMODEL>) request.getAttribute("emprestimos");
                        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                        if (emprestimos != null && !emprestimos.isEmpty()) {
                            for (EmprestimoMODEL e : emprestimos) {
                    %>
                    <tr>
                        <td><%= e.getIdEmprestimo() %></td>
                        <td><%= e.getNomeUsuario() %></td>
                        <td><%= e.getNomeLivro() %></td>
                        <td><%= e.getDataEmprestimo() != null ? sdf.format(e.getDataEmprestimo()) : "-" %></td>
                        <td><%= e.getDataPrevistaDevolucao() != null ? sdf.format(e.getDataPrevistaDevolucao()) : "-" %></td>
                        <td><%= e.getDataRealDevolucao() != null ? sdf.format(e.getDataRealDevolucao()) : "-" %></td>
                        <td>
                            <% if (e.getMulta() != null && e.getMulta().doubleValue() > 0) { %>
                                <span class="text-danger fw-bold">R$ <%= String.format("%.2f", e.getMulta()) %></span>
                            <% } else { %> - <% } %>
                        </td>
                        <td>
                            <%
                                String badge = "bg-secondary";
                                if ("Emprestado".equals(e.getStatus())) badge = "bg-warning";
                                else if ("Devolvido".equals(e.getStatus())) badge = "bg-success";
                            %>
                            <span class="badge <%= badge %>"><%= e.getStatus() %></span>
                        </td>
                        
                        <td>
                            <% if ("Emprestado".equals(e.getStatus())) { %>
                                <a href="${pageContext.request.contextPath}/emprestimos?acao=devolver&id=<%= e.getIdEmprestimo() %>"
                                   class="btn btn-sm btn-devolver d-inline-flex align-items-center gap-1">
                                    <i class="bi bi-arrow-counterclockwise"></i>
                                    Devolver
                                </a>
                            <% } else { %>
                                <button class="btn btn-sm btn-secondary d-inline-flex align-items-center gap-1" disabled style="opacity: 0.6; cursor: not-allowed;">
                                    <i class="bi bi-check-circle-fill"></i>
                                    Devolvido
                                </button>
                            <% } %>
                        </td>
                        
                        <td>
                            <a href="${pageContext.request.contextPath}/emprestimos?acao=excluir&id=<%= e.getIdEmprestimo() %>"
                               class="btn btn-sm btn-danger d-inline-flex align-items-center gap-1"
                               onclick="return confirm('Excluir este empréstimo?')">
                                <i class="bi bi-trash-fill"></i>
                                Excluir
                            </a>
                        </td>
                    </tr>
                    <%  }
                        } else { %>
                    <tr><td colspan="10" class="text-center text-muted py-3">Nenhum empréstimo registrado.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>