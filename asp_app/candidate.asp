<!--#include file="config.inc"-->
<%
If Session("username") = "" Or Session("role") <> "candidate" Then
    Response.Redirect("login.asp?role=candidate")
End If

Dim sql, rs
sql = "SELECT * FROM Results WHERE UserName='" & Session("username") & "'"
Set rs = ConnResults.Execute(sql)
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>考生成绩</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
<div class="container">
    <h2>欢迎，<%=Session("username")%></h2>
    <h3>成绩查询</h3>
    <% If Not rs.EOF Then %>
        <p>总分: <%=rs("Score")%></p>
        <p>排名: <%=rs("Rank")%></p>
    <% Else %>
        <p>暂无成绩信息</p>
    <% End If %>
    <p><a href="index.asp">返回首页</a></p>
</div>
</body>
</html>
<%
rs.Close
ConnResults.Close
%>
