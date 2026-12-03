<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Page</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

    <div class="max-w-5xl mx-auto px-6 py-12">

        <h1 class="text-4xl font-bold text-purple-700 mb-8">
            Home Page
        </h1>

        <!-- Navigation -->
        <div class="flex gap-4 mb-10">

            <a href="/newproduct"
               class="bg-purple-600 hover:bg-purple-700 text-white font-semibold px-6 py-3 rounded-lg shadow transition">
                New Product
            </a>

            <a href="/newcategory"
               class="bg-indigo-600 hover:bg-indigo-700 text-white font-semibold px-6 py-3 rounded-lg shadow transition">
                New Category
            </a>

        </div>

        <!-- Products and Categories -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

            <!-- Products -->
            <div class="bg-white rounded-xl shadow-md p-6">

                <h2 class="text-2xl font-bold text-gray-800 mb-4">
                    Products
                </h2>

                <ul class="divide-y divide-gray-200">

                    <c:forEach var="products" items="${product}">
                        <li class="py-3">
                            <a href="/products/${products.id}"
                               class="text-purple-600 hover:text-purple-800 hover:underline font-medium">
                                <c:out value="${products.name}"/>
                            </a>
                        </li>
                    </c:forEach>

                </ul>
            </div>

            <!-- Categories -->
            <div class="bg-white rounded-xl shadow-md p-6">

                <h2 class="text-2xl font-bold text-gray-800 mb-4">
                    Categories
                </h2>

                <ul class="divide-y divide-gray-200">

                    <c:forEach var="categories" items="${category}">
                        <li class="py-3">
                            <a href="/categories/${categories.id}"
                               class="text-indigo-600 hover:text-indigo-800 hover:underline font-medium">
                                <c:out value="${categories.name}"/>
                            </a>
                        </li>
                    </c:forEach>

                </ul>
            </div>

        </div>

    </div>

</body>
</html>
