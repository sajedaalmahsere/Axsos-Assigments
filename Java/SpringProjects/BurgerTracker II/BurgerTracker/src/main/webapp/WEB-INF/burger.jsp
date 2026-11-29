<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>Burger Tracker</h1>

    <table border="1">
        <thead>
            <tr>
                <th>Burger Name</th>
                <th>Restaurant Name</th>
                <th>Rating</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="burger" items="${burgers}">
                <tr>
                    <td><c:out value="${burger.burgerName}"></c:out></td>
                    <td><c:out value="${burger.resturantName}"></c:out></td>
                    <td><c:out value="${burger.rating}"></c:out></td>
                    <td><a href="/edit/${burger.id}">edit</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
	
    <form:form action="/addburger" method="post" modelAttribute="burger">

        <h1>
            Add Burger
        </h1>

        <div>
            <form:label path="burgerName">
                Burger Name
            </form:label>
            <form:input path="burgerName"/>
            <form:errors path="burgerName"/>
        </div>

        <div>
            <form:label path="resturantName">
                Restaurant Name:
            </form:label>
            <form:input path="resturantName"/>
        </div>

        <div>
            <form:label path="rating">
                Rating:
            </form:label>
            <form:input type="number" path="rating" min= "1" max = "5"/>
        </div>

        <div>
            <form:label path="note">
                Notes:
            </form:label>
            <form:textarea path="note" />
        </div>

        <div class="pt-2">
            <input type="submit" value="Submit">
        </div>

    </form:form>
	
</body>
</html>