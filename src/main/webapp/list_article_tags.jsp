<%@ page import="org.hibernate.Session" %>
<%@ page import="java.util.List" %>
<%@ page import="com.news.model.ArticleTag" %>
<%@ page import="util.HibernateUtil" %>

<%
    Session hibSession = HibernateUtil.getSessionFactory().openSession();
    List<ArticleTag> tags = hibSession.createQuery("from ArticleTag", ArticleTag.class).list();
    hibSession.close();
%>

<html>
<head><title>List Tags</title></head>
<body>
    <h2>Tags</h2>
    <ul>
        <% for(ArticleTag t : tags){ %>
            <li><%= t.getTagName() %></li>
        <% } %>
    </ul>
</body>
</html>
