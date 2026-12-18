<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Library Management System</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <nav class="navbar">

        <div class="logo">
            📚 Library Management System
        </div>

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/books">
                View Books
            </a>

            <a href="${pageContext.request.contextPath}/addBook">
                Add Book
            </a>

        </div>

    </nav>

    <section class="hero">

        <div class="hero-content">

            <h1>Welcome to Library Management System</h1>

            <p>
                Manage your library efficiently.
                Add, view, update and delete books easily.
            </p>

            <div class="buttons">

                <a href="${pageContext.request.contextPath}/books"
                   class="btn view-btn">
                    View Books
                </a>

                <a href="${pageContext.request.contextPath}/addBook"
                   class="btn add-btn">
                    + Add New Book
                </a>

            </div>

        </div>

    </section>

    <section class="features">

        <h2>Library Features</h2>

        <div class="cards">

            <div class="card">
                <h3>📚 View Books</h3>
                <p>Explore all available books in the library.</p>

                <a href="${pageContext.request.contextPath}/books">
                    View Books
                </a>
            </div>

            <div class="card">
                <h3>➕ Add Books</h3>
                <p>Add new books to your library database.</p>

                <a href="${pageContext.request.contextPath}/addBook">
                    Add Book
                </a>
            </div>

            <div class="card">
                <h3>✏️ Manage Books</h3>
                <p>Update and delete existing book records.</p>

                <a href="${pageContext.request.contextPath}/books">
                    Manage Books
                </a>
            </div>

        </div>

    </section>

    <footer>
        <p>
            Library Management System |
            Developed by Palak
        </p>
    </footer>

</body>
</html>