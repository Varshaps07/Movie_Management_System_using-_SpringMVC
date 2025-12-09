<%@  page isELIgnored="false" %> 
<!DOCTYPE html>
<%@page import="test.Movie"%>
<%@page import="java.util.List"%>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<div align="center">

<h1> movie details ...</h1>

<h3 style="color: green"> ${message}</h3>

<table border ="2">
<tr>



<th> genre:</th>
<th> image:</th>
<th> NAME:</th>
<th> rating:</th>
<th> action:</th>

</tr>
<%List<Movie>movies =(List<Movie>)request.getAttribute("movies"); 
%>
<% for(Movie movie:movies) {
%>
<tr>
<td> <%=movie.getGenre() %></td>
<td> <img  height="100px" width="100px" src="<%=movie.getImage() %> ">      </td>
<td> <%=movie.getName() %></td>
<td> <%=movie.getRatings() %></td>

<td> 
<a href="edit?id=<%=movie.getId()%>">
<button>EDIT</button> </a>
<a href="delete?id=<%=movie.getId()%>">
<button>DELETE</button></a>
 </td>


</tr>
<%} %>

</table>

</div>
</body>
</html>


