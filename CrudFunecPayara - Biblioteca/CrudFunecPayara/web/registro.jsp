<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Biblioteca — Criar Conta</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="d-flex align-items-center justify-content-center" style="min-height:100vh">
    <div class="card card-auth p-4" style="width:420px">
        <h4 class="text-center auth-title mb-1">Labirinto Literário</h4>
        <p class="text-center text-muted mb-4">Criar nova conta!</p>

        <% if (request.getAttribute("erro") != null) { %>
            <div class="alert alert-danger py-2"><%= request.getAttribute("erro") %></div>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/registro">
            <div class="mb-3">
                <label class="form-label">Nome completo *</label>
                <input type="text" name="nome" class="form-control" required maxlength="150"
                       value="${nome}">
            </div>
            <div class="mb-3">
                <label class="form-label">E-mail *</label>
                <input type="email" name="email" class="form-control" required maxlength="100"
                       value="${email}">
            </div>
            <div class="mb-3">
                <label class="form-label">Data de nascimento *</label>
                <input type="date" name="dataNascimento" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Senha *</label>
                <input type="password" name="senha" class="form-control" required minlength="4">
            </div>
            <div class="mb-4">
                <label class="form-label">Confirmar senha *</label>
                <input type="password" name="confirmarSenha" class="form-control" required minlength="4">
            </div>
            <button type="submit" class="btn btn-primary w-100">Criar conta</button>
        </form>

        <hr class="my-3">
        <p class="text-center mb-0">
            Já tem conta?
            <a href="${pageContext.request.contextPath}/login" style="color:var(--purple-main);font-weight:600">Entrar</a>
        </p>
    </div>
</body>
</html>
