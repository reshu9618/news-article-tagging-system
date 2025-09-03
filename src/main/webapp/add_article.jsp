<%@ page contentType="text/html; charset=ISO-8859-1" %>
<html>
<head>
    <title>Add New Article</title>
    <style>
        :root{
            --primary:#007bff;
            --primary-dark:#0056b3;
            --bg:#f4f6fa;
            --card:#ffffff;
            --text:#333;
            --muted:#666;
            --radius:10px;
        }
        *{box-sizing:border-box;}
        body{
            margin:0;
            font-family: Arial, sans-serif;
            background: var(--bg);
            color: var(--text);
            display:flex;
            align-items:center;
            justify-content:center;
            min-height:100vh;
        }
        .card{
            width: min(720px, 92vw);
            background: var(--card);
            border-radius: var(--radius);
            box-shadow: 0 10px 24px rgba(0,0,0,.08);
            padding:32px;
        }
        h1{
            margin:0 0 8px;
            text-align:center;
            font-size:28px;
        }
        .subtitle{
            text-align:center;
            color: var(--muted);
            margin-bottom:28px;
            font-size:14px;
        }
        .field{
            margin-bottom:18px;
        }
        label{
            display:block;
            margin-bottom:8px;
            font-weight:bold;
        }
        input[type="text"],
        textarea{
            width:100%;
            padding:12px 14px;
            border:1px solid #d9dce3;
            border-radius:8px;
            font-size:15px;
            outline:none;
            transition:border-color .2s, box-shadow .2s;
            background:#fff;
        }
        input[type="text"]:focus,
        textarea:focus{
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(0,123,255,.12);
        }
        textarea{
            min-height:160px;
            resize:vertical;
            line-height:1.5;
        }
        .actions{
            display:flex;
            gap:12px;
            justify-content:flex-end;
            margin-top:8px;
        }
        .btn{
            border:0;
            padding:12px 18px;
            border-radius:8px;
            cursor:pointer;
            font-weight:bold;
            font-size:14px;
            transition: transform .02s ease, background .2s;
        }
        .btn:active{ transform: scale(.98); }
        .btn-primary{
            background: var(--primary);
            color:#fff;
        }
        .btn-primary:hover{ background: var(--primary-dark); }
        .btn-ghost{
            background:#eef2f7;
            color:#2b2f36;
        }
        .top-links{
            text-align:center;
            margin-bottom:18px;
        }
        .top-links a{
            color: var(--primary);
            text-decoration:none;
        }
        .top-links a:hover{ text-decoration:underline; }
    </style>
</head>
<body>
    <div class="card">
        <h1>Add New Article</h1>
        <div class="subtitle">Enter a clear title and detailed content for your news article.</div>

        <div class="top-links">
            <a href="index.jsp">Back to Home</a>
        </div>

        <form action="addArticleServlet" method="post">
            <div class="field">
                <label for="title">Title</label>
                <input id="title" name="title" type="text" placeholder="Enter article title" required />
            </div>

            <div class="field">
                <label for="content">Content</label>
                <textarea id="content" name="content" placeholder="Write the article content here..." required></textarea>
            </div>

            <div class="actions">
                <a class="btn btn-ghost" href="listArticlesServlet">Cancel</a>
                <button class="btn btn-primary" type="submit">Add Article</button>
            </div>
        </form>
    </div>
</body>
</html>
