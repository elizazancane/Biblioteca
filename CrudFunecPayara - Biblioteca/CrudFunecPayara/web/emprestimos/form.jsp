<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, MODEL.UsuarioMODEL, MODEL.LivroMODEL, java.time.LocalDate" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Novo Empréstimo</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body>
    <jsp:include page="/navbar.jsp"/>
    <div class="container" style="max-width:600px">

        <div class="card p-4">
            <h4 class="mb-4">+ Novo Empréstimo</h4>

            <% if (request.getAttribute("erro") != null) { %>
                <div class="alert alert-danger"><%= request.getAttribute("erro") %></div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/emprestimos">
                <input type="hidden" name="acao" value="salvar">

                <div class="mb-3">
                    <label class="form-label">Usuário *</label>
                    <select name="idUsuario" class="form-select" required>
                        <option value="">Selecione...</option>
                        <%
                            List<UsuarioMODEL> usuarios = (List<UsuarioMODEL>) request.getAttribute("usuarios");
                            if (usuarios != null) {
                                for (UsuarioMODEL u : usuarios) {
                                    if ("ativo".equals(u.getStatus())) {
                        %>
                        <option value="<%= u.getIdUsuario() %>"><%= u.getNome() %></option>
                        <%      }
                                }
                            }
                        %>
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Livro *</label>
                    <select name="idLivro" class="form-select" required>
                        <option value="">Selecione...</option>
                        <%
                            List<LivroMODEL> livros = (List<LivroMODEL>) request.getAttribute("livros");
                            if (livros != null) {
                                for (LivroMODEL l : livros) {
                                    if (l.getQuantidade() > 0) {
                        %>
                        <option value="<%= l.getIdLivro() %>"><%= l.getNome() %> — <%= l.getAutor() %> (Disp: <%= l.getQuantidade() %>)</option>
                        <%      }
                                }
                            }
                        %>
                    </select>
                </div>

                <div class="row">
                    <div class="col mb-3">
                        <label class="form-label">Data do Empréstimo *</label>
                        <input type="date" name="dataEmprestimo" class="form-control" required
                               value="<%= LocalDate.now() %>">
                    </div>
                    <div class="col mb-4">
                        <label class="form-label">Previsão de Devolução *</label>
                        <input type="date" name="dataPrevistaDevolucao" class="form-control" required
                               value="<%= LocalDate.now().plusDays(14) %>">
                    </div>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary px-4">Registrar</button>
                    <a href="${pageContext.request.contextPath}/emprestimos?acao=listar" class="btn btn-secondary px-4">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
