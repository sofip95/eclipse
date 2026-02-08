<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Result</title>
</head>
<body>
	<center>
	
	<h3>Result:
	<%
		String calculationResult = request.getAttribute("calculationResult").toString();
	%>
	<%=calculationResult %>
	
	</h3>
	<br>
	<h3>
	Result second way: ${calculationResult}
	</h3>
	</center>
</body>
</html>