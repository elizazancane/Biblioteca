<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="MODEL.EmprestimoMODEL, java.text.SimpleDateFormat, java.time.LocalDate" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registrar Devolução</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="/navbar.jsp"/>
    <div class="container" style="max-width:520px">

        <%
            EmprestimoMODEL emp = (EmprestimoMODEL) request.getAttribute("emprestimo");
            SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
        %>

        <div class="card p-4">
            <h4 class="mb-4">↩ Registrar Devolução</h4>

            <% if (request.getAttribute("erro") != null) { %>
                <div class="alert alert-danger"><%= request.getAttribute("erro") %></div>
            <% } %>

            <% if (emp != null) { %>
            <div class="card mb-4" style="background: var(--purple-pale); border: 1px solid var(--purple-border)">
                <div class="card-body">
                    <p><strong>Usuário:</strong> <%= emp.getNomeUsuario() %></p>
                    <p><strong>Livro:</strong> <%= emp.getNomeLivro() %></p>
                    <p><strong>Data do Empréstimo:</strong> <%= sdf.format(emp.getDataEmprestimo()) %></p>
                    <p class="mb-0"><strong>Previsão de Devolução:</strong> <%= sdf.format(emp.getDataPrevistaDevolucao()) %></p>
                </div>
            </div>

            <form method="post" action="${pageContext.request.contextPath}/emprestimos">
                <input type="hidden" name="acao" value="confirmarDevolucao">
                <input type="hidden" name="idEmprestimo" value="<%= emp.getIdEmprestimo() %>">

                <div class="mb-4">
                    <label class="form-label">Data de Devolução *</label>
                    <input type="date" name="dataRealDevolucao" class="form-control" required
                           value="<%= LocalDate.now() %>">
                    <div class="form-text">Multa calculada automaticamente: R$ 1,00 por dia de atraso.</div>
                </div>

                <div class="d-flex justify-content-between">
                    <button type="submit" class="btn btn-devolver px-4">Confirmar Devolução</button>
                    <a href="${pageContext.request.contextPath}/emprestimos?acao=listar" class="btn btn-danger px-4">Cancelar</a>
                </div>
            </form>
            <% } %>
        </div>
    </div>
</body>
</html>
