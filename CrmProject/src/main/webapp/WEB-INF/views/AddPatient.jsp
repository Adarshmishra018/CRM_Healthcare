




<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Patient Registration - HealthCRM</title>

  <!-- Bootstrap 5 & CRM Stylesheet -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>

  <style>
    .registration-card {
      max-width: 650px;
      margin: 40px auto;
      background: #ffffff;
      border: 1px solid var(--surface-border);
      border-radius: var(--radius-lg);
      padding: 36px;
      box-shadow: var(--shadow-lg);
    }
  </style>
</head>
<body>

  <!-- Navigation Header -->
  <jsp:include page="header-crm.jsp"/>

  <main class="container py-4 flex-grow-1">
    <div class="registration-card">
      
      <!-- Card Title & Description -->
      <div class="text-center mb-4">
        <div class="d-inline-flex p-3 rounded-circle bg-primary-subtle text-primary mb-2">
          <i class="bi bi-person-plus-fill fs-2"></i>
        </div>
        <h2 class="fw-bold text-dark">Patient Intake Registration</h2>
        <p class="text-muted small">Register a new patient into the hospital centralized database</p>
      </div>

      <!-- Success Notification (Fixed Color from Red to Emerald) -->
      <c:if test="${not empty sucessMsg}">
        <div class="alert alert-success d-flex align-items-center py-2 px-3 mb-4 rounded-3" role="alert">
          <i class="bi bi-check-circle-fill me-2 fs-5 text-success"></i>
          <div><c:out value="${sucessMsg}"/></div>
        </div>
      </c:if>

      <!-- Error Notification (Fixed Typo: "errrorMsg" -> "errorMsg") -->
      <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger d-flex align-items-center py-2 px-3 mb-4 rounded-3" role="alert">
          <i class="bi bi-exclamation-triangle-fill me-2 fs-5 text-danger"></i>
          <div><c:out value="${errorMsg}"/></div>
        </div>
      </c:if>

      <c:if test="${not empty model_error}">
        <div class="alert alert-danger py-2 px-3 mb-4 rounded-3">
          <c:out value="${model_error}"/>
        </div>
      </c:if>

      <!-- Registration Form -->
      <form action="regForm" method="post">
        <div class="row g-3">
          
          <!-- Full Name -->
          <div class="col-md-6">
            <div class="crm-form-group">
              <label for="name"><i class="bi bi-person me-1"></i> Full Legal Name</label>
              <input type="text" id="name" name="name" class="crm-input" placeholder="e.g. Johnathan Doe" required/>
            </div>
          </div>

          <!-- Disease / Diagnosis -->
          <div class="col-md-6">
            <div class="crm-form-group">
              <label for="disease"><i class="bi bi-heart-pulse me-1"></i> Diagnosis / Reason</label>
              <input type="text" id="disease" name="disease" class="crm-input" placeholder="e.g. Hypertension, Cardiology" required/>
            </div>
          </div>

          <!-- Email -->
          <div class="col-md-12">
            <div class="crm-form-group">
              <label for="email"><i class="bi bi-envelope me-1"></i> Email Address</label>
              <input type="email" id="email" name="email" class="crm-input" placeholder="patient@hospital.org" required/>
            </div>
          </div>

          <!-- Password -->
          <div class="col-md-6">
            <div class="crm-form-group">
              <label for="password"><i class="bi bi-lock me-1"></i> Password</label>
              <input type="password" id="password" name="password" class="crm-input" placeholder="At least 6 characters" required/>
            </div>
          </div>

          <!-- Phone Number (Fixed type="phoneno" to type="tel") -->
          <div class="col-md-6">
            <div class="crm-form-group">
              <label for="phoneno"><i class="bi bi-telephone me-1"></i> Contact Phone Number</label>
              <input type="tel" id="phoneno" name="phoneno" class="crm-input" placeholder="+1 (555) 000-0000" required/>
            </div>
          </div>

        </div>

        <!-- Submit Button -->
        <div class="d-grid mt-4">
          <button type="submit" class="btn-crm btn-crm-primary py-2 fs-6">
            <i class="bi bi-check2-circle"></i> Complete Patient Registration
          </button>
        </div>
      </form>

      <!-- Footer switch link -->
      <div class="text-center mt-4 pt-3 border-top">
        <span class="text-muted small">Already registered in the system? </span>
        <a href="${pageContext.request.contextPath}/login" class="text-primary fw-bold text-decoration-none small">
          Sign In Here &rarr;
        </a>
      </div>

    </div>
  </main>

  <footer class="crm-footer text-center">
    <div class="container small text-muted">
      &copy; 2026 HealthCRM System. Certified Clinical Intake Portal.
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
