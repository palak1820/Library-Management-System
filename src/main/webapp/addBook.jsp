<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Add Book</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f0f5fa;
        }

        nav {
            background-color: #123458;
            color: white;
            padding: 20px;
            text-align: center;
        }

        .container {
            max-width: 450px;
            margin: 40px auto;
            padding: 30px;
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px #cccccc;
        }

        h1 {
            text-align: center;
            color: #123458;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            border: 1px solid #cccccc;
            border-radius: 6px;
        }

        button {
            width: 100%;
            padding: 14px;
            margin-top: 25px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background-color: #0056b3;
        }

        a {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #007bff;
            text-decoration: none;
        }

    </style>

</head>

<body>

<nav>
    <h2>Library Management System</h2>
</nav>

<div class="container">

    <h1>
        ${empty book.id ? 'Add New Book' : 'Edit Book'}
    </h1>

    <form action="${pageContext.request.contextPath}/save"
          method="post">

        <c:if test="${not empty book.id}">

            <input type="hidden"
                   name="id"
                   value="${book.id}">

        </c:if>

        <label>Book Title</label>

        <input type="text"
               name="title"
               value="<c:out value='${book.title}'/>"
               placeholder="Enter book title"
               required>

        <label>Author</label>

        <input type="text"
               name="author"
               value="<c:out value='${book.author}'/>"
               placeholder="Enter author name"
               required>

        <label>ISBN</label>

        <input type="text"
               name="isbn"
               value="<c:out value='${book.isbn}'/>"
               placeholder="Enter ISBN number"
               required>

        <label>Publication Year</label>

        <input type="number"
               name="publicationYear"
               value="${book.publicationYear}"
               placeholder="Enter publication year"
               min="1"
               required>

        <button type="submit">
            Save Book
        </button>

    </form>

    <a href="${pageContext.request.contextPath}/books">
        Back to Books
    </a>

    <a href="${pageContext.request.contextPath}/">
        Back to Home
    </a>

</div>

</body>

</html>