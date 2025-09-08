<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
     <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html >  <!-- --xmlns:th="http://www.thymeleaf.org" -->
<head>
<meta charset="UTF-8">
<title>Insert title here</title>


<!-- bootstrap 5 links starts -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"/>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- bootstrap 5 links ends -->
<link rel="stylesheet" type="text/css" href="css/styleLogin.css"/>

</head>
<body>

<%
String login_error=(String)request.getAttribute("model_error");
%>

 <div class="login-box">
    <h2>Login</h2>
   <c:if test="${not empty model_error}">
   <h5 style="color:red;"> ${model_error} </h5>
   </c:if>
    <form action="loginform"  method="post">
      <div class="mb3">
        <label for="username">Username</label>
        <input type="text" name="name" placeholder="Enter username" >
      </div>
      <div class="mb3">
        <label for="password">Password</label>
        <input type="password" name="password" placeholder="Enter password" >
      </div>
      <button type="submit" value="submit">Login</button>
      <div class="links">
        <a href="#">Forgot Password?</a><br>
        <a href="AddPatient">Create Account</a>
      </div>
    </form>
  </div>
</body>
</html>