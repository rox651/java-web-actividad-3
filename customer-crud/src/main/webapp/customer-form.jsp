<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title><c:if test="${customer != null}">Edit Customer</c:if><c:if test="${customer == null}">New Customer</c:if></title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/assets/css/styles.css">
</head>
<body class="form-container">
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

        <div class="form-group">
            <label>Full Name:</label>
            <input type="text" name="nombreCompleto" value="<c:out value='${customer.nombreCompleto}' />" required />
        </div>
        <div class="form-group">
            <label>Document ID:</label>
            <input type="text" name="documentoIdentidad" value="<c:out value='${customer.documentoIdentidad}' />" />
        </div>
        <div class="form-group">
            <label>Email:</label>
            <input type="email" name="correo" value="<c:out value='${customer.correo}' />" />
        </div>
        <div class="form-group">
            <label>Phone:</label>
            <input type="text" name="telefono" value="<c:out value='${customer.telefono}' />" />
        </div>
        <div class="form-group">
            <label>Registration Date:</label>
            <input type="date" name="fechaInscripcion" value="<c:out value='${customer.fechaInscripcion}' />" required />
        </div>
        <div class="form-group">
            <label>Points:</label>
            <input type="number" name="puntosAcumulados" value="<c:out value='${customer != null ? customer.puntosAcumulados : 0}' />" />
        </div>
        <div class="form-group">
            <label>
                <input type="checkbox" name="esFrecuente" value="true" <c:if test="${customer.esFrecuente}">checked</c:if> />
                Frequent Customer
            </label>
        </div>

        <button type="submit">Save</button>
    </form>
    
    <a href="<%=request.getContextPath()%>/customers" class="back-link">Back to List</a>
</body>
</html>

