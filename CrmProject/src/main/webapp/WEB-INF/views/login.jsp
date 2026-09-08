


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sign In - HealthCRM Portal</title>

  <!-- Bootstrap 5 & CRM Stylesheet -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>

  <style>
    body {
      background: radial-gradient(circle at 10% 20%, rgba(2, 132, 199, 0.08) 0%, rgba(13, 148, 136, 0.05) 90.2%), #f8fafc;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }
    .login-container {
      max-width: 440px;
      margin: auto;
      width: 100%;
      padding: 20px;
    }
    .login-box {
      background: #ffffff;
      border: 1px solid var(--surface-border);
      border-radius: var(--radius-lg);
      padding: 36px;
      box-shadow: var(--shadow-lg);
    }
  </style>
</head>
<body>

  <!-- Navigation Bar -->
  <jsp:include page="header-crm.jsp"/>

  <div class="login-container">
    <div class="login-box">
      <!-- Top Branding -->
      <div class="text-center mb-4">
        <div class="d-inline-flex p-3 rounded-circle bg-primary-subtle text-primary mb-2">
          <i class="bi bi-shield-lock-fill fs-2"></i>
        </div>
        <h2 class="fw-bold text-dark">Portal Sign In</h2>
        <p class="text-muted small">Access your patient records & clinical dashboard</p>
      </div>

      <!-- Error Notification Display -->
      <c:if test="${not empty model_error}">
        <div class="alert alert-danger d-flex align-items-center py-2 px-3 mb-4 rounded-3 small" role="alert">
          <i class="bi bi-exclamation-triangle-fill me-2 fs-5"></i>
          <div><c:out value="${model_error}"/></div>
        </div>
      </c:if>

      <!-- Login Form (Action maps to Spring PostMapping "/loginform") -->
      <form action="loginform" method="post">
        <!-- CRITICAL FIX: Changed name="name" to name="email" to match Spring controller -->
        <div class="crm-form-group">
          <label for="email"><i class="bi bi-envelope me-1"></i> Registered Email Address</label>
          <input type="email" id="email" name="email" class="crm-input" placeholder="name@healthcrm.org" required autocomplete="email"/>
        </div>

        <div class="crm-form-group">
          <div class="d-flex justify-content-between align-items-center">
            <label for="password"><i class="bi bi-key me-1"></i> Password</label>
            <a href="#" class="small text-decoration-none text-primary">Forgot?</a>
          </div>
          <div class="position-relative">
            <input type="password" id="password" name="password" class="crm-input" placeholder="••••••••" required autocomplete="current-password"/>
          </div>
        </div>

        <div class="d-grid mt-4">
          <button type="submit" class="btn-crm btn-crm-primary py-2 fs-6">
            <i class="bi bi-box-arrow-in-right"></i> Sign In to Account
          </button>
        </div>
      </form>

      <!-- Divider & Create Account Link -->
      <div class="text-center mt-4 pt-3 border-top">
        <span class="text-muted small">New patient or care member? </span>
        <a href="${pageContext.request.contextPath}/AddPatient" class="text-primary fw-bold text-decoration-none small">
          Create Patient Account &rarr;
        </a>
      </div>
    </div>
  </div>

  <footer class="crm-footer text-center">
    <div class="container small text-muted">
      &copy; 2026 HealthCRM System. Encrypted 256-bit Healthcare Session.
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
