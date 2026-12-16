<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Talk Tracker</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-gradient-to-br from-purple-100 via-white to-indigo-100">
    <!-- Header -->
    <header class="text-center py-10">
        <h1 class="text-4xl md:text-5xl font-bold text-purple-800">
            Talk Tracker
        </h1>
        <p class="mt-3 text-gray-600 text-lg">
            A place for friends to share thoughts on Talking.
        </p>
    </header>
    <!-- Forms Container -->
    <main class="max-w-5xl mx-auto px-6 pb-12">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
            <!-- Register Card -->
            <section class="bg-white rounded-2xl shadow-xl p-8">
                <h2 class="text-2xl font-bold text-purple-800 mb-2">
                    Create an Account
                </h2>
                <p class="text-gray-500 mb-6">
                    Join our community
                </p>
                <form:form action="/register" method="post"
                    modelAttribute="register" class="space-y-4">
                    <div>
                        <form:label path="firstName"
                            class="block text-sm font-semibold text-gray-700 mb-1">
                            First Name
                        </form:label>
                        <form:input path="firstName"
                            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"/>
                        <form:errors path="firstName"
                            class="text-red-500 text-sm mt-1 block"/>
                    </div>
                    
                    <div>
                        <form:label path="lastName"
                            class="block text-sm font-semibold text-gray-700 mb-1">
                            Last Name
                        </form:label>
                        <form:input path="lastName"
                            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"/>
                        <form:errors path="lastName"
                            class="text-red-500 text-sm mt-1 block"/>
                    </div>
                    
                    <div>
                        <form:label path="email"
                            class="block text-sm font-semibold text-gray-700 mb-1">
                            Email
                        </form:label>
                        <form:input path="email" type="email"
                            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:outline-none focus:ring-2 focus:ring-purple-500"/>
                        <form:errors path="email"
                            class="text-red-500 text-sm mt-1 block"/>
                    </div>
                    <div>
                        <form:label path="password"
                            class="block text-sm font-semibold text-gray-700 mb-1">
                            Password
                        </form:label>
                        <form:password path="password"
                            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:outline-none focus:ring-2 focus:ring-purple-500"/>
                        <form:errors path="password"
                            class="text-red-500 text-sm mt-1 block"/>
                    </div>
                    <div>
                        <form:label path="confirm"
                            class="block text-sm font-semibold text-gray-700 mb-1">
                            Confirm Password
                        </form:label>
                        <form:password path="confirm"
                            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:outline-none focus:ring-2 focus:ring-purple-500"/>
                        <form:errors path="confirm"
                            class="text-red-500 text-sm mt-1 block"/>
                    </div>
                    <button type="submit"
                        class="w-full bg-purple-700 hover:bg-purple-800 text-white font-semibold py-3 rounded-lg transition duration-200 shadow-md">
                        Sign up
                    </button>
                </form:form>
            </section>
            <!-- Login Card -->
            <section class="bg-white rounded-2xl shadow-xl p-8">
                <h2 class="text-2xl font-bold text-indigo-800 mb-2">
                    Welcome Back!
                </h2>
                <p class="text-gray-500 mb-6">
                    Login to continue your journey.
                </p>
                <form:form action="/login" method="post"
                    modelAttribute="login" class="space-y-4">
                    <div>
                        <form:label path="email"
                            class="block text-sm font-semibold text-gray-700 mb-1">
                            Email
                        </form:label>
                        <form:input path="email" type="email"
                            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                        <form:errors path="email"
                            class="text-red-500 text-sm mt-1 block"/>
                    </div>
                    <div>
                        <form:label path="password"
                            class="block text-sm font-semibold text-gray-700 mb-1">
                            Password
                        </form:label>
                        <form:password path="password"
                            class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                        <form:errors path="password"
                            class="text-red-500 text-sm mt-1 block"/>
                    </div>
                    <button type="submit"
                        class="w-full bg-indigo-700 hover:bg-indigo-800 text-white font-semibold py-3 rounded-lg transition duration-200 shadow-md">
                        Login
                    </button>
                </form:form>
            </section>
        </div>
    </main>
    <!-- Footer -->
    <footer class="text-center py-6 text-gray-500 text-sm">
        © 2026 Talk Tracker.
    </footer>
</body>
</html>