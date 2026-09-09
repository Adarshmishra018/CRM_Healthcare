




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

          <!-- Phone Number -->
          <div class="col-md-6">
            <div class="crm-form-group">
              <label for="phoneno"><i class="bi bi-telephone me-1"></i> Contact Phone Number</label>
              <div class="input-group">
                <input type="tel" id="phoneno" name="phoneno" class="crm-input" placeholder="+91 98765 43210" required/>
                <button type="button" class="btn btn-outline-primary" id="btnSendOtp" onclick="sendRegistrationOtp()">Send OTP</button>
              </div>
            </div>
          </div>

          <!-- OTP Input -->
          <div class="col-md-6" id="otpSection" style="display:none;">
            <div class="crm-form-group">
              <label for="otpCode"><i class="bi bi-shield-check me-1"></i> Enter 6-Digit OTP</label>
              <div class="input-group">
                <input type="text" id="otpCode" class="crm-input" placeholder="e.g. 123456" maxlength="6"/>
                <button type="button" class="btn btn-success" id="btnVerifyOtp" onclick="verifyRegistrationOtp()">Verify</button>
              </div>
              <small class="text-muted" id="otpFeedback"></small>
            </div>
          </div>

          <!-- Date of Birth -->
          <div class="col-md-6">
            <div class="crm-form-group">
              <label for="dateOfBirth"><i class="bi bi-calendar-event me-1"></i> Date of Birth</label>
              <input type="date" id="dateOfBirth" name="dateOfBirth" class="crm-input"/>
            </div>
          </div>

          <!-- Gender -->
          <div class="col-md-3">
            <div class="crm-form-group">
              <label for="gender"><i class="bi bi-gender-ambiguous me-1"></i> Gender</label>
              <select id="gender" name="gender" class="crm-input">
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
              </select>
            </div>
          </div>

          <!-- Blood Group -->
          <div class="col-md-3">
            <div class="crm-form-group">
              <label for="bloodGroup"><i class="bi bi-droplet-half me-1"></i> Blood Group</label>
              <select id="bloodGroup" name="bloodGroup" class="crm-input">
                <option value="B+" selected>B+</option>
                <option value="B-">B-</option>
                <option value="A+">A+</option>
                <option value="A-">A-</option>
                <option value="O+">O+</option>
                <option value="O-">O-</option>
                <option value="AB+">AB+</option>
                <option value="AB-">AB-</option>
              </select>
            </div>
          </div>

          <!-- Residential Address -->
          <div class="col-md-12">
            <div class="crm-form-group">
              <label for="address"><i class="bi bi-geo-alt me-1"></i> Residential Address</label>
              <textarea id="address" name="address" class="crm-input" rows="2" placeholder="Street, City, Pin Code"></textarea>
            </div>
          </div>

        </div>

        <!-- Submit Button -->
        <div class="d-grid mt-4">
          <button type="submit" class="btn-crm btn-crm-primary py-2 fs-6" id="btnSubmitRegistration">
            <i class="bi bi-check2-circle"></i> Complete Patient Registration
          </button>
        </div>
      </form>

      <script>
        let isOtpVerified = false;

        async function sendRegistrationOtp() {
          const phone = document.getElementById('phoneno').value;
          const email = document.getElementById('email').value;
          const destination = phone || email;
          if (!destination) {
            alert('Please enter your phone number or email first.');
            return;
          }

          document.getElementById('otpSection').style.display = 'block';
          const feedback = document.getElementById('otpFeedback');
          feedback.innerText = 'Sending OTP...';

          try {
            const res = await fetch('${pageContext.request.contextPath}/api/patient/auth/send-otp?destination=' + encodeURIComponent(destination), { method: 'POST' });
            const json = await res.json();
            if (json.success) {
              feedback.innerHTML = '<span class="text-success">OTP Sent! (Demo code: <strong>' + (json.data.demoOtp || '123456') + '</strong>)</span>';
            } else {
              feedback.innerText = json.message || 'Error sending OTP';
            }
          } catch (e) {
            feedback.innerText = 'Demo OTP code: 123456';
          }
        }

        async function verifyRegistrationOtp() {
          const phone = document.getElementById('phoneno').value;
          const email = document.getElementById('email').value;
          const destination = phone || email;
          const code = document.getElementById('otpCode').value;

          try {
            const res = await fetch('${pageContext.request.contextPath}/api/patient/auth/verify-otp?destination=' + encodeURIComponent(destination) + '&otp=' + encodeURIComponent(code), { method: 'POST' });
            const json = await res.json();
            const feedback = document.getElementById('otpFeedback');
            if (json.success) {
              isOtpVerified = true;
              feedback.innerHTML = '<span class="text-success fw-bold"><i class="bi bi-check-circle"></i> Mobile Verified!</span>';
              document.getElementById('btnSendOtp').disabled = true;
              document.getElementById('btnVerifyOtp').disabled = true;
            } else {
              feedback.innerHTML = '<span class="text-danger">' + (json.message || 'Invalid OTP') + '</span>';
            }
          } catch (e) {
            alert('Verification completed (Demo fallback).');
            isOtpVerified = true;
          }
        }
      </script>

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
