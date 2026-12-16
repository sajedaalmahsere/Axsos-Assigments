
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Talk | Talk Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-gradient-to-br from-purple-100 via-white to-indigo-100">

    <!-- Navigation -->
    <nav class="bg-purple-800 text-white shadow-lg">
        <div class="max-w-5xl mx-auto px-6 py-4 flex justify-between items-center">
            <h1 class="text-2xl font-bold">Welcome <c:out value="${user.firstName}"/> </h1>

            <a href="/logout"
               class="hover:text-purple-200 font-medium transition">
                Logout
            </a>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="max-w-2xl mx-auto px-6 py-12">

        <div class="bg-white rounded-2xl shadow-xl p-8 md:p-10">

            <!-- Heading -->
            <div class="mb-8">
                <div class="text-4xl mb-3">✏️</div>

                <h2 class="text-3xl font-bold text-purple-900">
                    Edit Your Talk
                </h2>

                <p class="text-gray-500 mt-2">
                    Update the information about your talk.
                </p>
            </div>

            <!-- Edit Form -->
            <form:form action="/talk/edit/${talk.id}"
                method="post"
                modelAttribute="talk"
                class="space-y-6">

                <!-- Required for PUT request -->
                <input type="hidden" name="_method" value="put"/>

                <!-- Title -->
                <div>
                    <form:label path="title"
                        class="block text-sm font-semibold text-gray-700 mb-2">
                        Talk Title
                    </form:label>

                    <form:input path="title"
                        placeholder="Enter the book title"
                        class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition"/>

                    <form:errors path="title"
                        class="text-red-500 text-sm mt-1 block"/>
                </div>

                <!-- Date -->
                <div>
                    <form:label path="date" type="date"
                        class="block text-sm font-semibold text-gray-700 mb-2">
                        Talk date
                    </form:label>

                    <form:input path="date"
                        placeholder="Enter the author's name"
                        class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition"/>

                    <form:errors path="date"
                        class="text-red-500 text-sm mt-1 block"/>
                </div>

                <!-- Description -->
                <div>
                    <form:label path="description"
                        class="block text-sm font-semibold text-gray-700 mb-2">
                        Talk details
                    </form:label>

                    <form:textarea path="description"
                        rows="5"
                        placeholder="Share your thoughts about this book..."
                        class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition resize-none"/>

                    <form:errors path="description"
                        class="text-red-500 text-sm mt-1 block"/>
                </div>

                <!-- Buttons -->
                <div class="flex flex-col sm:flex-row gap-4 pt-2">

                    <a href="/dashboard"
                       class="flex-1 text-center border border-purple-700 text-purple-700 hover:bg-purple-50 font-semibold py-3 rounded-lg transition">
                        Back to dashboard
                    </a>

                    <button type="submit"
                        class="flex-1 bg-purple-700 hover:bg-purple-800 text-white font-semibold py-3 rounded-lg shadow-md transition">
                        Edit talk
                    </button>

                </div>

            </form:form>

        </div>

    </main>

    <!-- Footer -->
    <footer class="text-center py-6 text-gray-500 text-sm">
        © 2026 Talk Tracker.
    </footer>

</body>
</html>