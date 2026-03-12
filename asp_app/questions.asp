<!--#include file="config.inc"-->
<%
Dim sql, rs
sql = "SELECT * FROM Questions"
Set rs = ConnResults.Execute(sql)
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>常见考题</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
<div class="container">
    <h2>常见考题</h2>
    <ol>
        <% Do While Not rs.EOF %>
            <li><%=rs("Question")%></li>
            <% rs.MoveNext %>
        <% Loop %>
    </ol>
    <p><a href="index.asp">返回首页</a></p>
</div>
</body>
</html>
<%
rs.Close
ConnResults.Close
%>
