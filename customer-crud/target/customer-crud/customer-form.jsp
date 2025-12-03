<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title><c:if test="${customer != null}">Edit Customer</c:if><c:if test="${customer == null}">New Customer</c:if></title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; max-width: 600px; margin: 20px auto; }
        h1 { text-align: center; }
        form { border: 1px solid #ddd; padding: 20px; border-radius: 5px; }
        div { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], input[type="email"], input[type="date"], input[type="number"] {
            width: 100%; padding: 8px; box-sizing: border-box;
        }
        button { background-color: #28a745; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #218838; }
        a { display: inline-block; margin-top: 10px; text-decoration: none; color: #007bff; }
    </style>
</head>
<body>
    <h1>
        <c:if test="${customer != null}">Edit Customer</c:if>
        <c:if test="${customer == null}">New Customer</c:if>
    </h1>

    <c:if test="${customer != null}">
        <form action="<%=request.getContextPath()%>/customers/update" method="post">
        <input type="hidden" name="id" value="<c:out value='${customer.id}' />" />
    </c:if>
    <c:if test="${customer == null}">
        <form action="<%=request.getContextPath()%>/customers/insert" method="post">
    </c:if>

        <div>
            <label>Full Name:</label>
            <input type="text" name="nombreCompleto" value="<c:out value='${customer.nombreCompleto}' />" required />
        </div>
        <div>
            <label>Document ID:</label>
            <input type="text" name="documentoIdentidad" value="<c:out value='${customer.documentoIdentidad}' />" />
        </div>
        <div>
            <label>Email:</label>
            <input type="email" name="correo" value="<c:out value='${customer.correo}' />" />
        </div>
        <div>
            <label>Phone:</label>
            <input type="text" name="telefono" value="<c:out value='${customer.telefono}' />" />
        </div>
        <div>
            <label>Registration Date:</label>
            <input type="date" name="fechaInscripcion" value="<c:out value='${customer.fechaInscripcion}' />" required />
        </div>
        <div>
            <label>Points:</label>
            <input type="number" name="puntosAcumulados" value="<c:out value='${customer != null ? customer.puntosAcumulados : 0}' />" />
        </div>
        <div>
            <label>
                <input type="checkbox" name="esFrecuente" value="true" <c:if test="${customer.esFrecuente}">checked</c:if> />
                Frequent Customer
            </label>
        </div>

        <button type="submit">Save</button>
    </form>
    
    <a href="<%=request.getContextPath()%>/customers">Back to List</a>
</body>
</html>

