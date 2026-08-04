<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Biblioteca — Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="d-flex align-items-center justify-content-center" style="min-height:100vh">
    <div class="card card-auth p-4" style="width:400px">
        <h4 class="text-center auth-title mb-1">Labirinto Literário</h4>
        <p class="text-center text-muted mb-4">Acesse sua conta!</p>

        <% if (request.getAttribute("erro") != null) { %>
            <div class="alert alert-danger py-2"><%= request.getAttribute("erro") %></div>
        <% } %>
        <% if ("registrado".equals(request.getParameter("msg"))) { %>
            <div class="alert alert-success py-2">Conta criada com sucesso! Faça login.</div>
        <% } %>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <div class="mb-3">
                <label class="form-label">E-mail</label>
                <input type="email" name="email" class="form-control" required autofocus>
            </div>
            <div class="mb-4">
                <label class="form-label">Senha</label>
                <input type="password" name="senha" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Entrar</button>
        </form>

        <hr class="my-3">
        <p class="text-center mb-0">
            Não tem conta?
            <a href="${pageContext.request.contextPath}/registro" style="color:var(--purple-main);font-weight:600">Criar conta</a>
        </p>
    </div>
</body>
</html>