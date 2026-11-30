
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login and Registration</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 min-h-screen py-10">

    <div class="max-w-5xl mx-auto px-6">

        <h1 class="text-3xl font-bold text-center text-gray-800 mb-10">
            Welcome Back!
        </h1>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

            <!-- Login Form -->
            <div class="bg-white p-8 rounded-xl shadow-lg">

                <h2 class="text-2xl font-bold text-indigo-700 mb-6">
                    Login
                </h2>

                <form:form action="/login" method="post" modelAttribute="newLogin">

                    <div class="mb-5">
                        <form:label path="email" class="block text-gray-700 font-medium mb-2">
                            Email
                        </form:label>

                        <form:errors path="email" cssClass="text-red-500 text-sm block mb-2"/>

                        <form:input path="email"
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </div>

                    <div class="mb-6">
                        <form:label path="password" class="block text-gray-700 font-medium mb-2">
                            Password
                        </form:label>

                        <form:errors path="password" cssClass="text-red-500 text-sm block mb-2"/>

                        <form:password path="password"
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </div>

                    <input type="submit" value="Login"
                        class="w-full bg-indigo-600 text-white py-3 rounded-lg font-semibold cursor-pointer hover:bg-indigo-700 transition duration-200"/>

                </form:form>
            </div>

            <!-- Registration Form -->
            <div class="bg-white p-8 rounded-xl shadow-lg">

                <h2 class="text-2xl font-bold text-indigo-700 mb-6">
                    Create an Account
                </h2>

                <form:form action="/register" method="post" modelAttribute="newUser">

                    <div class="mb-5">
                        <form:label path="userName" class="block text-gray-700 font-medium mb-2">
                            User Name
                        </form:label>

                        <form:errors path="userName" cssClass="text-red-500 text-sm block mb-2"/>

                        <form:input path="userName"
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </div>

                    <div class="mb-5">
                        <form:label path="email" class="block text-gray-700 font-medium mb-2">
                            Email
                        </form:label>

                        <form:errors path="email" cssClass="text-red-500 text-sm block mb-2"/>

                        <form:input path="email"
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </div>

                    <div class="mb-5">
                        <form:label path="password" class="block text-gray-700 font-medium mb-2">
                            Password
                        </form:label>

                        <form:errors path="password" cssClass="text-red-500 text-sm block mb-2"/>

                        <form:password path="password"
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </div>

                    <div class="mb-6">
                        <form:label path="confirm" class="block text-gray-700 font-medium mb-2">
                            Confirm Password
                        </form:label>

                        <form:errors path="confirm" cssClass="text-red-500 text-sm block mb-2"/>

                        <form:password path="confirm"
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    </div>

                    <input type="submit" value="Register"
                        class="w-full bg-indigo-600 text-white py-3 rounded-lg font-semibold cursor-pointer hover:bg-indigo-700 transition duration-200"/>

                </form:form>
            </div>

        </div>
    </div>

</body>
</html>
