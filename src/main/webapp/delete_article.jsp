<%@ page contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Delete Article</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f6fa; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .card { background: #fff; padding: 30px; border-radius: 10px; box-shadow: 0 8px 18px rgba(0,0,0,.1); width: 400px; }
        h2 { text-align: center; margin-bottom: 20px; }
        label { font-weight: bold; display: block; margin-bottom: 5px; }
        input[type="text"] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 6px; margin-bottom: 15px; }
        input[type="submit"] { padding: 10px 16px; background: #dc3545; color: #fff; border: none; border-radius: 6px; cursor: pointer; font-weight: bold; }
        input[type="submit"]:hover { background: #b02a37; }
    </style>
</head>
<body>
    <div class="card">
        <h2>Delete Article</h2>
        <form action="${pageContext.request.contextPath}/DeleteNewsArticleServlet" method="post">
            <label for="id">Article ID:</label>
            <input type="text" name="id" required />

            <input type="submit" value="Delete Article" />
        </form>
    </div>
</body>
</html>
