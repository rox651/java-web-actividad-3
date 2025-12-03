<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Customer Management</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/assets/css/styles.css">
</head>
<body>
    <h1>Customer List</h1>
    
    <% String error = request.getParameter("error"); %>
    <% if (error != null) { %>
        <div class="error-msg">
            <strong>Error:</strong> <%= error %>
        </div>
    <% } %>

    <a href="<%=request.getContextPath()%>/customers/new" class="btn btn-add">Add New Customer</a>
    
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Document</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Frequent</th>
                <th>Registration Date</th>
                <th>Points</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="customer" items="${listCustomers}">
                <tr>
                    <td><c:out value="${customer.id}" /></td>
                    <td><c:out value="${customer.nombreCompleto}" /></td>
                    <td><c:out value="${customer.documentoIdentidad}" /></td>
                    <td><c:out value="${customer.correo}" /></td>
                    <td><c:out value="${customer.telefono}" /></td>
                    <td><c:out value="${customer.esFrecuente ? 'Yes' : 'No'}" /></td>
                    <td><c:out value="${customer.fechaInscripcion}" /></td>
                    <td><c:out value="${customer.puntosAcumulados}" /></td>
                    <td>
                        <a href="<%=request.getContextPath()%>/customers/edit?id=<c:out value='${customer.id}' />" class="btn btn-edit">Edit</a>
                        <a href="<%=request.getContextPath()%>/customers/delete?id=<c:out value='${customer.id}' />" class="btn btn-delete" onclick="return confirm('Are you sure?');">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>

