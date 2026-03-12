<!--#include file="config.inc"-->
<%
If Session("username") = "" Or Session("role") <> "admin" Then
    Response.Redirect("login.asp?role=admin")
End If

Dim sql, rs
sql = "SELECT * FROM Results"
Set rs = ConnResults.Execute(sql)
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>管理员后台</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
<div class="container">
    <h2>管理员 <%=Session("username")%></h2>
    <h3>所有考生成绩</h3>
    <table border="1" cellpadding="5" cellspacing="0">
        <tr><th>用户名</th><th>总分</th><th>排名</th></tr>
        <% Do While Not rs.EOF %>
            <tr>
                <td><%=rs("UserName")%></td>
                <td><%=rs("Score")%></td>
                <td><%=rs("Rank")%></td>
            </tr>
            <% rs.MoveNext %>
        <% Loop %>
    </table>
    <p><a href="questions.asp">查看常见考题</a></p>
    <p><a href="index.asp">退出</a></p>
</div>
</body>
</html>
<%
rs.Close
ConnResults.Close
%>
