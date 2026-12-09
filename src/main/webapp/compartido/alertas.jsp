
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String mensaje = (String) session.getAttribute("MENSAJE");
String error = (String) session.getAttribute("MENSAJE_ERROR");

session.removeAttribute("MENSAJE");
session.removeAttribute("MENSAJE_ERROR");
%>

<% if (mensaje != null) { %>
<script>
Swal.fire({
    toast: true,
    position: 'bottom-end',
    icon: 'success',
    title: '<%= mensaje.replace("\\", "\\\\").replace("'", "\\'").replace("\n", " ") %>',
    showConfirmButton: false,
    timer: 4000,
    timerProgressBar: true,
    background: '#ffffff',
    color: '#333333'
});
</script>
<% } %>

<% if (error != null) { %>
<script>
Swal.fire({
    toast: true,
    position: 'bottom-end',
    icon: 'error',
    title: '<%= error.replace("\\", "\\\\").replace("'", "\\'").replace("\n", " ") %>',
    showConfirmButton: false,
    timer: 4000,
    timerProgressBar: true,
    background: '#ffffff',
    color: '#333333'
});
</script>
<% } %>
