<%@ page import="java.util.List" %>
<%@ page import="com.news.model.NewsArticle" %>
<%
    List<NewsArticle> articles = (List<NewsArticle>) request.getAttribute("articles");
%>
<html>
<head>
    <title>List Articles</title>
    <style>
        body { font-family: Arial, sans-serif; padding: 20px; background: #f8f9fa; }
        table { width: 100%; border-collapse: collapse; background: #fff; box-shadow: 0 8px 18px rgba(0,0,0,.1); }
        th, td { border: 1px solid #ccc; padding: 12px; text-align: left; }
        th { background: #007bff; color: white; }
        tr:nth-child(even) { background: #f2f2f2; }
        .btn { padding: 6px 12px; border: none; border-radius: 6px; cursor: pointer; font-weight: bold; }
        .btn-update { background: #28a745; color: white; }
        .btn-update:hover { background: #218838; }
        .btn-delete { background: #dc3545; color: white; }
        .btn-delete:hover { background: #b02a37; }
    </style>
</head>
<body>
    <h2>Articles</h2>
    <%
        if (articles != null && !articles.isEmpty()) {
    %>
        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Content</th>
                <th>Actions</th>
            </tr>
            <%
                for (NewsArticle a : articles) {
            %>
                <tr>
                    <td><%= a.getId() %></td>
                    <td><%= a.getTitle() %></td>
                    <td><%= a.getContent() %></td>
                    <td>
                        <form action="UpdateNewsArticleServlet" method="get" style="display:inline;">
                            <input type="hidden" name="id" value="<%= a.getId() %>" />
                            <button type="submit" class="btn btn-update">Update</button>
                        </form>
                        <form action="DeleteNewsArticleServlet" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="<%= a.getId() %>" />
                            <button type="submit" class="btn btn-delete">Delete</button>
                        </form>
                    </td>
                </tr>
            <%
                }
            %>
        </table>
    <%
        } else {
    %>
        <p>No articles found.</p>
    <%
        }
    %>
</body>
</html>
