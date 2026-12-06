
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Details | Book Club</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-gradient-to-br from-purple-100 via-white to-indigo-100">

    <!-- Navigation -->
    <nav class="bg-purple-800 text-white shadow-lg">
        <div class="max-w-5xl mx-auto px-6 py-4 flex justify-between items-center">
            <h1 class="text-2xl font-bold">Book Club</h1>

            <a href="/books"
               class="hover:text-purple-200 font-medium transition">
                Back to Shelves
            </a>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="max-w-3xl mx-auto px-6 py-12">

        <div class="bg-white rounded-2xl shadow-xl overflow-hidden">

            <!-- Book Header -->
            <div class="bg-purple-800 text-white p-8">
                <p class="text-purple-200 text-sm font-semibold uppercase tracking-wider mb-3">
                    Book Details
                </p>

                <h2 class="text-3xl md:text-4xl font-bold">
                    <c:out value="${book.title}"/>
                </h2>

                <p class="mt-3 text-purple-100">
                    Written by
                    <span class="font-semibold">
                        <c:out value="${book.author}"/>
                    </span>
                </p>
            </div>

            <!-- Book Information -->
            <div class="p-8 space-y-8">

                <!-- Posted By -->
                <div>
                    <p class="text-sm text-gray-500 font-semibold uppercase tracking-wide">
                        Shared by
                    </p>

                    <p class="text-lg text-purple-800 font-semibold mt-1">
                        <c:out value="${book.user.userName}"/>
                    </p>

                    <p class="text-gray-600 mt-1">
                        Read
                        <span class="font-semibold">
                            <c:out value="${book.title}"/>
                        </span>
                        by <c:out value="${book.author}"/>.
                    </p>
                </div>

                <!-- Thoughts -->
                <div class="bg-purple-50 border-l-4 border-purple-600 rounded-lg p-6">

                    <h3 class="text-xl font-bold text-purple-900 mb-3">
                        💭 Reader's Thoughts
                    </h3>

                    <p class="text-gray-700 leading-relaxed whitespace-pre-line">
                        <c:out value="${book.description}"/>
                    </p>

                </div>

                <!-- Owner Actions -->
                <c:if test="${sessionScope.userId == book.user.id}">

                    <div class="flex flex-col sm:flex-row gap-4 pt-4 border-t border-gray-100">

                        <a href="/books/edit/${book.id}"
                           class="flex-1 text-center bg-purple-700 hover:bg-purple-800 text-white font-semibold py-3 rounded-lg transition shadow-md">
                            Edit Book
                        </a>

                        <form:form action="/books/delete/${book.id}" method="post"
                            class="flex-1">

                            <input type="hidden" name="_method" value="delete"/>

                            <button type="submit"
                                class="w-full bg-red-500 hover:bg-red-600 text-white font-semibold py-3 rounded-lg transition shadow-md">
                                Delete Book
                            </button>

                        </form:form>

                    </div>

                </c:if>

            </div>
        </div>

        <!-- Back Link -->
        <div class="text-center mt-6">
            <a href="/books"
               class="text-purple-700 hover:text-purple-900 font-semibold hover:underline">
                ← Back to All Books
            </a>
        </div>

    </main>

    <!-- Footer -->
    <footer class="text-center py-6 text-gray-500 text-sm">
        © 2026 Book Club. Made for book lovers.
    </footer>

</body>
</html>
