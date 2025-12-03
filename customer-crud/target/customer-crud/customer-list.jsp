<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Customer Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h1 { text-align: center; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .btn { padding: 5px 10px; text-decoration: none; border-radius: 4px; color: white; }
        .btn-add { background-color: #28a745; float: right; margin-bottom: 10px; }
        .btn-edit { background-color: #007bff; }
        .btn-delete { background-color: #dc3545; }
    </style>
</head>
<body>
    <h1>Customer List</h1>
    
    <% String error = request.getParameter("error"); %>
    <% if (error != null) { %>
        <div style="background-color: #f8d7da; color: #721c24; padding: 10px; margin-bottom: 15px; border: 1px solid #f5c6cb; border-radius: 4px;">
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

