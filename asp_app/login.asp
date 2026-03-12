<!--#include file="config.inc"-->
<%
Dim role, msg
role = Request.QueryString("role")
If role = "" Then role = "candidate"

If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
    Dim username, password, sql, rs
    username = Request.Form("username")
    password = Request.Form("password")
    sql = "SELECT * FROM Users WHERE UserName='" & username & "' AND [Password]='" & password & "' AND Role='" & role & "'"
    Set rs = ConnUsers.Execute(sql)
    If Not rs.EOF Then
        Session("username") = username
        Session("role") = role
        If role = "admin" Then
            Response.Redirect("admin.asp")
        Else
            Response.Redirect("candidate.asp")
        End If
    Else
        msg = "用户名或密码错误"
    End If
    rs.Close
End If
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title>登录</title>
    <link rel="stylesheet" href="style.css" />
</head>
<body>
<div class="container">
    <h2><% If role="admin" Then Response.Write("管理员") Else Response.Write("考生") End If %>登录</h2>
    <% If msg <> "" Then %>
    <p style="color:red"><%=msg%></p>
    <% End If %>
    <form method="post" action="login.asp?role=<%=role%>">
        <p>用户名: <input type="text" name="username" required/></p>
        <p>密码: <input type="password" name="password" required/></p>
        <p><input type="submit" value="登录"/></p>
    </form>
</div>
</body>
</html>
