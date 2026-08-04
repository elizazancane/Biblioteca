<%@ page contentType="text/html;charset=UTF-8" %>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<nav class="navbar navbar-expand-lg mb-4">
    <div class="container">
        <a class="navbar-brand text-white" href="${pageContext.request.contextPath}/livros?acao=listar">Labirinto Literário</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/livros?acao=listar">Livros</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/usuarios?acao=listar">Usuários</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/emprestimos?acao=listar">Empréstimos</a>
                </li>
            </ul>
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="bi bi-box-arrow-left"></i> Sair</a>
                </li>
            </ul>
        </div>
    </div>
</nav>
