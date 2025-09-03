<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.news.model.NewsArticle" %>
<%
    NewsArticle article = (NewsArticle) request.getAttribute("article");
    if (article == null) {
%>
    <html>
    <head><title>Article Not Found</title></head>
    <body>
        <h2 style="color:red; text-align:center;">Article not found!</h2>
        <p style="text-align:center;"><a href="ListArticlesServlet">Back to Articles</a></p>
    </body>
    </html>
<%
        return; // stop rendering if article is null
    }
%>
<html>
<head>
    <title>Update Article</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6fa;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .card {
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 18px rgba(0,0,0,.1);
            width: 600px;
        }
        h1 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        .field {
            margin-bottom: 15px;
        }
        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
        input[type="text"], textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }
        textarea {
            min-height: 140px;
            resize: vertical;
        }
        .actions {
            text-align: right;
            margin-top: 15px;
        }
        .btn {
            padding: 10px 16px;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            margin-left: 5px;
        }
        .btn-primary {
            background: #007bff;
            color: #fff;
        }
        .btn-primary:hover {
            background: #0056b3;
        }
        .btn-cancel {
            background: #ddd;
            color: #333;
            text-decoration: none;
            padding: 10px 16px;
            border-radius: 6px;
        }
        .btn-cancel:hover {
            background: #bbb;
        }
    </style>
</head>
<body>
    <div class="card">
        <h1>Update Article</h1>
        <form action="UpdateNewsArticleServlet" method="post">
            <input type="hidden" name="id" value="<%= article.getId() %>" />

            <div class="field">
                <label for="title">Title</label>
                <input type="text" id="title" name="title" value="<%= article.getTitle() %>" required />
            </div>

            <div class="field">
                <label for="content">Content</label>
                <textarea id="content" name="content" required><%= article.getContent() %></textarea>
            </div>

            <div class="actions">
                <a href="ListArticlesServlet" class="btn-cancel">Cancel</a>
                <button type="submit" class="btn btn-primary">Update Article</button>
            </div>
        </form>
    </div>
</body>
</html>
