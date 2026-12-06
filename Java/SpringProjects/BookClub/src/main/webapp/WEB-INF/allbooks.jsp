<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Club Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-purple-50">
    <!-- Navigation -->
    <nav class="bg-purple-800 text-white shadow-lg">
        <div class="max-w-6xl mx-auto px-6 py-4 flex justify-between items-center">
            <h1 class="text-2xl font-bold">Book Club</h1>
            <a href="/logout"
               class="bg-white text-purple-800 px-5 py-2 rounded-lg font-semibold hover:bg-purple-100 transition">
                Logout
            </a>
        </div>
    </nav>
    <main class="max-w-6xl mx-auto px-6 py-10">
        <!-- Welcome Section -->
        <div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-5 mb-10">
            <div>
                <h2 class="text-3xl font-bold text-purple-900">
                    Welcome, <c:out value="${user.userName}"/>!
                </h2>
                <p class="text-gray-600 mt-2">
                    Books from everyone's shelves 📚
                </p>
            </div>
            <a href="/books/new"
               class="bg-purple-700 hover:bg-purple-800 text-white px-6 py-3 rounded-lg font-semibold shadow-md transition">
                + Add to My Shelf
            </a>
        </div>
        <!-- Books Section -->
        <section class="bg-white rounded-2xl shadow-lg overflow-hidden">
            <div class="p-6 border-b border-purple-100">
                <h3 class="text-xl font-bold text-purple-900">
                    Community Bookshelf
                </h3>
                <p class="text-gray-500 text-sm mt-1">
                    Explore books shared by our community.
                </p>
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left">
                    <thead class="bg-purple-100 text-purple-900">
                        <tr>
                            <th class="px-6 py-4 font-semibold">ID</th>
                            <th class="px-6 py-4 font-semibold">Title</th>
                            <th class="px-6 py-4 font-semibold">Author Name</th>
                            <th class="px-6 py-4 font-semibold">Posted By</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-100">
                        <c:forEach var="book" items="${books}">
                            <tr class="hover:bg-purple-50 transition">
                                <td class="px-6 py-4 text-gray-600">
                                    <c:out value="${book.id}"/>
                                </td>
                                <td class="px-6 py-4">
                                    <a href="/books/${book.id}"
                                       class="text-purple-700 font-semibold hover:text-purple-900 hover:underline">
                                        <c:out value="${book.title}"/>
                                    </a>
                                </td>
                                <td class="px-6 py-4 text-gray-700">
                                    <c:out value="${book.author}"/>
                               </td>
                                <td class="px-6 py-4 text-gray-700">
                                    <c:out value="${book.user.userName}"/>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
           </div>
            <!-- Empty State -->
            <c:if test="${empty books}">
                <div class="text-center py-12">
                    <p class="text-4xl mb-3">📚</p>
                    <h4 class="text-lg font-semibold text-gray-700">
                        No books yet!
                    </h4>
                    <p class="text-gray-500 mt-1">
                        Be the first to add a book to the community.
                    </p>
                </div>
            </c:if>
        </section>
    </main>
    <!-- Footer -->
    <footer class="text-center py-6 text-gray-500 text-sm">
        © 2026 Book Club. Made for book lovers.
    </footer>
</body>
</html>
