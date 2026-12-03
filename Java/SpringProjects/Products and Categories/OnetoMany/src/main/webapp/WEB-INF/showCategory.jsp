
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Category Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

    <div class="max-w-3xl mx-auto px-6 py-12">

        <!-- Header -->
        <div class="flex justify-between items-center mb-8">

            <h1 class="text-3xl font-bold text-purple-700">
                ${category.name}
            </h1>

            <a href="/"
               class="text-purple-600 hover:text-purple-800 font-medium hover:underline">
                Home
            </a>

        </div>

        <!-- Products in Category -->
        <div class="bg-white rounded-xl shadow-md p-8 mb-8">

            <h2 class="text-xl font-bold text-gray-800 mb-5">
                Products in this category
            </h2>

            <c:choose>
                <c:when test="${not empty category.products}">

                    <ul class="divide-y divide-gray-200">

                        <c:forEach var="product" items="${category.products}">
                            <li class="py-3 flex items-center justify-between">

                                <span class="text-gray-700 font-medium">
                                    <c:out value="${product.name}"/>
                                </span>

                                <span class="text-sm text-purple-600 bg-purple-100 px-3 py-1 rounded-full">
                                    Product
                                </span>

                            </li>
                        </c:forEach>

                    </ul>

                </c:when>

                <c:otherwise>
                    <p class="text-gray-500">
                        No products have been added to this category yet.
                    </p>
                </c:otherwise>
            </c:choose>

        </div>

        <!-- Add Product -->
        <div class="bg-white rounded-xl shadow-md p-8">

            <h2 class="text-xl font-bold text-gray-800 mb-5">
                Add a product to this category
            </h2>

            <form action="/categories/${category.id}" method="post">

                <label for="productid"
                       class="block text-gray-700 font-semibold mb-2">
                    Select a product:
                </label>

                <select name="productid" id="productid"
                    class="w-full border border-gray-300 rounded-lg px-4 py-3 mb-6 focus:outline-none focus:ring-2 focus:ring-purple-500">

                    <option value="" disabled selected>
                        Choose a product
                    </option>

                    <c:forEach var="product" items="${products}">
                        <option value="${product.id}">
                            <c:out value="${product.name}"/>
                        </option>
                    </c:forEach>

                </select>

                <button type="submit"
                    class="bg-purple-600 hover:bg-purple-700 text-white font-semibold px-6 py-3 rounded-lg shadow transition">
                    + Add Product
                </button>

            </form>

        </div>

    </div>

</body>
</html>
