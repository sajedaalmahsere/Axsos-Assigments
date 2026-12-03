
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen">

    <div class="max-w-3xl mx-auto px-6 py-12">

        <!-- Header -->
        <div class="flex justify-between items-center mb-8">

            <h1 class="text-3xl font-bold text-purple-700">
                <c:out value="${product.name}"/>
            </h1>

            <a href="/"
               class="text-purple-600 hover:text-purple-800 font-medium hover:underline">
                Home
            </a>

        </div>

        <!-- Categories assigned to Product -->
        <div class="bg-white rounded-xl shadow-md p-8 mb-8">

            <h2 class="text-xl font-bold text-gray-800 mb-5">
                Categories
            </h2>

            <c:choose>
                <c:when test="${not empty product.categories}">

                    <ul class="divide-y divide-gray-200">

                        <c:forEach var="category" items="${product.categories}">
                            <li class="py-3">
                                <span class="text-gray-700 font-medium">
                                    <c:out value="${category.name}"/>
                                </span>
                            </li>
                        </c:forEach>

                    </ul>

                </c:when>

                <c:otherwise>
                    <p class="text-gray-500">
                        This product does not belong to any category yet.
                    </p>
                </c:otherwise>
            </c:choose>

        </div>

        <!-- Add Product to Category -->
        <div class="bg-white rounded-xl shadow-md p-8">

            <h2 class="text-xl font-bold text-gray-800 mb-5">
                Add this product to a category
            </h2>

            <form:form action="/products/${product.id}"
                       method="post"
                       modelAttribute="product">

                <label for="categoryid"
                       class="block text-gray-700 font-semibold mb-2">
                    Select Category:
                </label>

                <select name="categoryid" id="categoryid"
                    class="w-full border border-gray-300 rounded-lg px-4 py-3 mb-6 focus:outline-none focus:ring-2 focus:ring-purple-500">

                    <option value="" disabled selected>
                        Choose a category
                    </option>

                    <c:forEach var="category" items="${categories}">
                        <option value="${category.id}">
                            <c:out value="${category.name}"/>
                        </option>
                    </c:forEach>

                </select>

                <button type="submit"
                    class="bg-purple-600 hover:bg-purple-700 text-white font-semibold px-6 py-3 rounded-lg shadow transition">
                    + Add to Category
                </button>

            </form:form>

        </div>

    </div>

</body>
</html>
