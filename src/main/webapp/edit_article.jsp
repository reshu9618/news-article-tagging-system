<%@ page import="com.news.model.NewsArticle" %>
<%
    NewsArticle article = (NewsArticle) request.getAttribute("article");
%>
<form action="UpdateNewsArticleServlet" method="post">
    <input type="hidden" name="id" value="<%= article.getId() %>"/>
    Title: <input type="text" name="title" value="<%= article.getTitle() %>"/><br/>
    Content: <textarea name="content"><%= article.getContent() %></textarea><br/>
    <input type="submit" value="Update"/>
</form>
