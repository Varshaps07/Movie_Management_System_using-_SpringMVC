<%@  page isELIgnored="false" %> 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movie-Update</title>
</head>
<body>
<div align="center">
<h1>Update Record</h1>
 <form action="update-movie" method="post">
 <input type="hidden" name="id" value="${movie.id}">
<div>
<label for="name">Name:</label>
<input type="text" value="${movie.name}" name="name" placeholder="Enter Name" id="name" />
</div>
<div>
<label for="genre">Genre:</label>
<input type="text" value="${movie.genre}" name="genre" placeholder="Enter Genre" id="genre" />
</div>
<div>
<label for="rating">Rating:</label>
<input type="number" value="${movie.rating}" name="rating" placeholder="Enter Rating" id="rating" />
</div>
<div>
<label for="image">Image:</label>
<input type="text" value="${movie.image}" name="image" placeholder="Enter Image" id="image" />
</div>
<div>
<button>Update</button>
</div>
</form>
</div>
</body>
</html>