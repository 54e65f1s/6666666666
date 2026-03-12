<%
Dim ConnUsers, ConnResults
Set ConnUsers = Server.CreateObject("ADODB.Connection")
ConnUsers.Open "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" & Server.MapPath("users.accdb") & ";Persist Security Info=False;"
Set ConnResults = Server.CreateObject("ADODB.Connection")
ConnResults.Open "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" & Server.MapPath("results.accdb") & ";Persist Security Info=False;"
%>
