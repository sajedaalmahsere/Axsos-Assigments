
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen flex items-center justify-center">

    <div class="bg-white shadow-xl rounded-2xl p-10 w-full max-w-lg text-center">

        <div class="mb-6">
            <div class="bg-indigo-100 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4">
                <span class="text-4xl">👋</span>
            </div>

            <h1 class="text-3xl font-bold text-gray-800 mb-3">
                Welcome,
                <span class="text-indigo-600">
                    <c:out value="${user.userName}"/>
                </span>
            </h1>

            <p class="text-gray-500 text-lg">
                You are logged in as
            </p>

            <p class="text-gray-700 font-medium mt-2">
                <c:out value="${user.email}"/>
            </p>
        </div>

        <div class="border-t border-gray-200 pt-6">
            <a href="/logout"
                class="inline-block bg-red-500 text-white px-8 py-3 rounded-lg font-semibold hover:bg-red-600 transition duration-200">
                Log out
            </a>
        </div>

    </div>

</body>
</html>
