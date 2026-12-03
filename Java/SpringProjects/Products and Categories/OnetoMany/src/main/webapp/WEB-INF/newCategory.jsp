
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>New Category</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

    <div class="max-w-xl mx-auto px-6 py-12">

        <!-- Header -->
        <div class="flex justify-between items-center mb-8">

            <h1 class="text-3xl font-bold text-purple-700">
                New Category
            </h1>

            <a href="/"
               class="text-purple-600 hover:text-purple-800 font-medium hover:underline">
                Home
            </a>

        </div>

        <!-- Form Card -->
        <div class="bg-white p-8 rounded-xl shadow-md">

            <form:form action="/newcategory" method="post" modelAttribute="category">

                <div class="mb-6">

                    <form:label path="name"
                        cssClass="block text-gray-700 font-semibold mb-2">
                        Category Name:
                    </form:label>

                    <form:input path="name"
                        cssClass="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"/>

                    <form:errors path="name"
                        cssClass="text-red-500 text-sm mt-2 block"/>

                </div>

                <button type="submit"
                    class="w-full bg-purple-600 hover:bg-purple-700 text-white font-semibold py-3 rounded-lg shadow transition">
                    Create Category
                </button>

            </form:form>

        </div>

    </div>

</body>
</html>
