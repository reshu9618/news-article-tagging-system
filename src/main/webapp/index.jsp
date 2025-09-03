<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>News Article Tagging System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f4f6f9;
            font-family: 'Segoe UI', sans-serif;
        }
        .main-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            padding: 40px;
            width: 100%;
            max-width: 420px;
            text-align: center;
        }
        .main-card h2 {
            font-weight: 600;
            margin-bottom: 30px;
            color: #222;
        }
        .btn-custom {
            width: 100%;
            margin-bottom: 12px;
            padding: 12px;
            font-size: 15px;
            border-radius: 8px;
        }
        .btn-custom i {
            margin-right: 6px;
        }
    </style>
</head>
<body>
    <div class="main-card">
        <h2>News Article Tagging System</h2>

        <a href="add_article.jsp" class="btn btn-primary btn-custom">
            <i class="bi bi-plus-circle"></i> Add Article
        </a>
        <a href="list_articles.jsp" class="btn btn-outline-primary btn-custom">
            <i class="bi bi-file-earmark-text"></i> View Articles
        </a>
        <a href="update_article.jsp" class="btn btn-outline-secondary btn-custom">
            <i class="bi bi-pencil-square"></i> Update Article
        </a>
        <a href="delete_article.jsp" class="btn btn-outline-danger btn-custom">
            <i class="bi bi-trash"></i> Delete Article
        </a>
        <a href="add_tag.jsp" class="btn btn-outline-info btn-custom">
            <i class="bi bi-tag"></i> Add Tag
        </a>
        <a href="list_article_tags.jsp" class="btn btn-outline-dark btn-custom">
            <i class="bi bi-list-ul"></i> List Tags
        </a>
    </div>

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
