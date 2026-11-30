<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	          <h2 >
                Edit an Expense
            </h2>
            <form:form action="/expenses/${expense.id}"
                method="post"
                modelAttribute="expense">
              
               <input type="hidden" name="_method" value="put"/>
                
                <div>
                    <form:label path="name">
                        Expense Name:
                    </form:label>
                    <form:input path="name"/>

                    <form:errors path="name"/>
                </div>

                <div>
                    <form:label path="vendor">
                        Vendor:
                    </form:label>
                    <form:input path="vendor"/>
                    <form:errors path="vendor"/>
                </div>

                <!-- Amount -->
                <div>
                    <form:label path="amount">
                        Amount:
                    </form:label>
                    <form:input path="amount"/>
                    <form:errors path="amount"/>
                </div>

                <div>
                    <form:label path="desc">
                        Description:
                    </form:label>
                    <form:input path="desc"/>
                    <form:errors path="desc"/>
                </div>

                <input type="submit" value="Submit"/>
            </form:form>
</body>
</html>