
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Save Travels</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen py-12 px-4">
    <div class="max-w-5xl mx-auto space-y-10">
        <!-- Expenses Table -->
        <div class="bg-white p-8 rounded-xl shadow-lg">
            <h1 class="text-3xl font-bold text-gray-800 mb-6">
                Save Travels
            </h1>
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-indigo-600 text-white">
                            <th class="px-6 py-4 rounded-tl-lg">Expense</th>
                            <th class="px-6 py-4">Vendor</th>
                            <th class="px-6 py-4">Amount</th>
                            <th class="px-6 py-4 rounded-tr-lg">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="expense" items="${expenses}">
                            <tr class="border-b border-gray-200 hover:bg-indigo-50 transition">
                                <td class="px-6 py-4 text-gray-700">
                                    <a href="/expenses/show/${expense.id}"><c:out value="${expense.name}"/></a>
                                </td>
                                <td class="px-6 py-4 text-gray-700">
                                    <c:out value="${expense.vendor}"/>
                                </td>
                                <td class="px-6 py-4 text-gray-700 font-medium">
                                    $<c:out value="${expense.amount}"/>
                                </td>
                                <td class="px-6 py-4">
                                	<a href="/expenses/${expense.id}/edit"  class="text-indigo-600 hover:text-indigo-800 font-semibold">>
                                	Edit</a> 
                                	
                                	<form action="/expenses/${expense.id}" method="post">
    									<input type="hidden" name="_method" value="delete">
    									<input type="submit" value="Delete">
									</form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
        <!-- Add Expense Form -->
        <div class="bg-white p-8 rounded-xl shadow-lg">
            <h2 class="text-2xl font-bold text-gray-800 mb-6">
                Add an Expense
            </h2>
            <form:form action="/expenses/addExpense"
                method="post"
                modelAttribute="expense"
                cssClass="space-y-5">
                <!-- Expense Name -->
                <div>
                    <form:label path="name"
                        cssClass="block text-sm font-semibold text-gray-700 mb-2">
                        Expense Name:
                    </form:label>
                    <form:input path="name"
                        cssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>

                    <form:errors path="name"
                        cssClass="text-red-500 text-sm mt-1 block"/>
                </div>
                <!-- Vendor -->
                <div>
                    <form:label path="vendor"
                        cssClass="block text-sm font-semibold text-gray-700 mb-2">
                        Vendor:
                    </form:label>
                    <form:input path="vendor"
                        cssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    <form:errors path="vendor"
                        cssClass="text-red-500 text-sm mt-1 block"/>
                </div>

                <!-- Amount -->
                <div>
                    <form:label path="amount"
                        cssClass="block text-sm font-semibold text-gray-700 mb-2">
                        Amount:
                    </form:label>
                    <form:input path="amount"
                        cssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    <form:errors path="amount"
                        cssClass="text-red-500 text-sm mt-1 block"/>
                </div>
                <!-- Description -->
                <div>
                    <form:label path="desc"
                        cssClass="block text-sm font-semibold text-gray-700 mb-2">
                        Description:
                    </form:label>
                    <form:input path="desc"
                        cssClass="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
                    <form:errors path="desc"
                        cssClass="text-red-500 text-sm mt-1 block"/>
                </div>
                <!-- Submit -->
                <input type="submit" value="Submit"
                    class="w-full bg-indigo-600 hover:bg-indigo-700 text-white font-semibold py-3 rounded-lg cursor-pointer transition duration-200"/>
            </form:form>
        </div>
    </div>
</body>
</html>
