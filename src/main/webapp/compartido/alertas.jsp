<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% if (session.getAttribute("MENSAJE") != null) { %>
<script>
  Swal.fire({ title: "${sessionScope.MENSAJE}", icon: "success" });
</script>
<% session.removeAttribute("MENSAJE"); } %>
<% if (session.getAttribute("MENSAJE_ERROR") != null) { %>
<script>
  Swal.fire({ title: "${sessionScope.MENSAJE_ERROR}", icon: "warning" });
</script>
<% session.removeAttribute("MENSAJE_ERROR"); } %>
