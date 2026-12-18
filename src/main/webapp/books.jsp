<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Books</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background: #f0f5fa;
            margin: 0;
        }

        nav {
            background: #006da8;
            color: white;
            padding: 20px;
        }

        .container {
            width: 90%;
            margin: 40px auto;
        }

        h1 {
            text-align: center;
            color: #006da8;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            margin-top: 25px;
        }

        th, td {
            padding: 15px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #006da8;
            color: white;
        }

        tr:hover {
            background: #f2f2f2;
        }

        .btn {
            display: inline-block;
            padding: 10px 15px;
            color: white;
            background: #006da8;
            text-decoration: none;
            border-radius: 5px;
            border: none;
            cursor: pointer;
        }

        .edit {
            background: #198754;
        }

        .delete {
            background: #dc3545;
        }

    </style>
</head>

<body>

<nav>
    <h2>Library Management System</h2>
</nav>

<div class="container">

    <h1>All Books</h1>

    <a href="/" class="btn">Home</a>

    <a href="/addBook" class="btn">
        + Add New Book
    </a>

    <table>

        <thead>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Author</th>
                <th>ISBN</th>
                <th>Publication Year</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach var="book" items="${books}">

                <tr>

                    <td>${book.id}</td>

                    <td>
                        <c:out value="${book.title}"/>
                    </td>

                    <td>
                        <c:out value="${book.author}"/>
                    </td>

                    <td>
                        <c:out value="${book.isbn}"/>
                    </td>

                    <td>${book.publicationYear}</td>

                    <td>

                        <a href="/edit/${book.id}"
                           class="btn edit">
                            Edit
                        </a>

                        <form action="/delete/${book.id}"
                              method="post"
                              style="display:inline;"
                              onsubmit="return confirm('Delete this book?')">

                            <button type="submit"
                                    class="btn delete">
                                Delete
                            </button>

                        </form>

                    </td>

                </tr>

            </c:forEach>

            <c:if test="${empty books}">
                <tr>
                    <td colspan="6">
                        No books available. Add a new book.
                    </td>
                </tr>
            </c:if>

        </tbody>

    </table>

</div>

</body>
</html>