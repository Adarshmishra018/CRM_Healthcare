<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    body { background: #f0f2f5; font-family: Arial, sans-serif; display: flex; align-items: center; justify-content: center; height: 100vh; }
    .container { background: white; padding: 2rem; border-radius: 8px; max-width: 400px; width: 90%; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
    h2 { text-align: center; margin-bottom: 1.5rem; }
    .form-group { margin-bottom: 1rem; }
    label { display: block; margin-bottom: 0.5rem; font-weight: bold; }
    input[type="text"], input[type="email"], input[type="password"] {
      width: 100%; padding: 0.75rem; border: 1px solid #ccc; border-radius: 4px;
    }
    input:focus { border-color: #007BFF; outline: none; }
    .checkbox-group { display: flex; align-items: center; gap: 0.5rem; }
    .submit-btn {
      width: 100%; padding: 0.75rem; border: none; background: #007BFF; color: white;
      border-radius: 4px; font-size: 1rem; cursor: pointer;
    }
    .submit-btn:hover { background: #0056b3; }
    .signin { text-align: center; margin-top: 1rem; font-size: 0.9rem; }
    .signin a { color: #007BFF; text-decoration: none; }
  </style>
</head>
<body>

<div class="container">

<c:if test="${not empty model_error }">
	${model_error}
</c:if>

    <h2>Create Account</h2>
    
    <c:if test="${not empty sucessMsg }">
    	<h4 style="color:red"> ${sucessMsg} </h4>
    </c:if>
    
    <c:if test="${not empty errrorMsg }">
    	<h4 style="color:red"> ${errorMsg} </h4>
    </c:if>
    
    
    <form action="regForm" method="post">
      <div class="form-group">
        <label for="first">First Name</label>
        <input type="text"  name="name" placeholder="Your name" required>
      </div>
      <div class="form-group">
        <label for="last">Disease</label>
        <input type="text" name="disease" placeholder="Your Disease" required>
      </div>
      <div class="form-group">
        <label for="email">Email Address</label>
        <input type="email" name="email" placeholder="Your email" required>
      </div>
      <div class="form-group">
        <label for="psw">Password</label>
        <input type="password"  name="password" placeholder="Enter password" required>
      </div>
      <div class="form-group">
        <label for="psw-repeat">Phone Number</label>
        <input type="phoneno" name="phoneno" placeholder="Pnter Phone no" required>
      </div>
      
      <button type="submit" value="submit">Register</button>
    </form>
    <div class="signin">
      Already have an account? <a href="login">Sign in</a>
    </div>
  </div>
</body>
</html>