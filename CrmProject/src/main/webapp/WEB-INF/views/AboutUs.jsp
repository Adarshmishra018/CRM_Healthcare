

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>About Us - HealthCRM Solutions</title>

  <!-- Bootstrap 5 & CRM Stylesheet -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>

  <!-- Navigation Header -->
  <jsp:include page="header-crm.jsp"/>

  <main class="container py-5 flex-grow-1">

    <!-- Hero Title -->
    <div class="text-center mb-5">
      <span class="badge-pill badge-pill-primary mb-2">Our Clinical Mission</span>
      <h1 class="fw-bold text-dark display-5">Transforming Healthcare Management</h1>
      <p class="text-muted mx-auto" style="max-width: 700px;">
        HealthCRM unites clinical departments, diagnostic laboratories, and patient administration into a single secure, intelligent ecosystem.
      </p>
    </div>

    <!-- Core Values Grid -->
    <div class="row g-4 mb-5">
      <div class="col-md-4">
        <div class="crm-card text-center h-100 p-4">
          <div class="stat-icon-wrapper stat-icon-blue mx-auto mb-3">
            <i class="bi bi-heart-pulse-fill"></i>
          </div>
          <h4 class="fw-bold">Patient-Centric Care</h4>
          <p class="text-muted small">Every tool and diagnostic feature is engineered around empathetic, responsive, and prompt patient recovery.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="crm-card text-center h-100 p-4">
          <div class="stat-icon-wrapper stat-icon-emerald mx-auto mb-3">
            <i class="bi bi-shield-lock-fill"></i>
          </div>
          <h4 class="fw-bold">Clinical Privacy & Trust</h4>
          <p class="text-muted small">Encrypted electronic records safeguard patient confidentiality under rigorous HIPAA and GDPR safety protocols.</p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="crm-card text-center h-100 p-4">
          <div class="stat-icon-wrapper stat-icon-purple mx-auto mb-3">
            <i class="bi bi-lightning-charge-fill"></i>
          </div>
          <h4 class="fw-bold">Diagnostic Velocity</h4>
          <p class="text-muted small">Streamlined lab reporting and automated doctor triage shorten waiting periods and accelerate consultations.</p>
        </div>
      </div>
    </div>

    <!-- Clinical Leadership Team -->
    <div class="mb-5">
      <div class="text-center mb-4">
        <h2 class="fw-bold">Clinical Leadership</h2>
        <p class="text-muted small">Guided by veteran medical practitioners and health-tech visionaries</p>
      </div>

      <div class="row g-4">
        <div class="col-lg-3 col-md-6">
          <div class="crm-card text-center p-4">
            <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=300&auto=format&fit=crop&q=80" 
                 alt="Dr. Jane Doe" class="rounded-circle mb-3 mx-auto shadow-sm" style="width: 100px; height: 100px; object-fit: cover;"/>
            <h5 class="fw-bold mb-1">Dr. Jane Doe</h5>
            <div class="badge-pill badge-pill-primary mb-2">Chief Medical Officer</div>
            <p class="text-muted small">15+ years leading cardiology and clinical governance programs.</p>
          </div>
        </div>

        <div class="col-lg-3 col-md-6">
          <div class="crm-card text-center p-4">
            <img src="https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&auto=format&fit=crop&q=80" 
                 alt="Dr. John Smith" class="rounded-circle mb-3 mx-auto shadow-sm" style="width: 100px; height: 100px; object-fit: cover;"/>
            <h5 class="fw-bold mb-1">Dr. John Smith</h5>
            <div class="badge-pill badge-pill-primary mb-2">Head of Diagnostics</div>
            <p class="text-muted small">Specialist in digital radiology, pathology, and laboratory informatics.</p>
          </div>
        </div>

        <div class="col-lg-3 col-md-6">
          <div class="crm-card text-center p-4">
            <img src="https://images.unsplash.com/photo-1594824813571-638f026365da?w=300&auto=format&fit=crop&q=80" 
                 alt="Emily Davis" class="rounded-circle mb-3 mx-auto shadow-sm" style="width: 100px; height: 100px; object-fit: cover;"/>
            <h5 class="fw-bold mb-1">Emily Davis</h5>
            <div class="badge-pill badge-pill-primary mb-2">Director of Patient Care</div>
            <p class="text-muted small">Oversees patient triage experiences and community hospital outreach.</p>
          </div>
        </div>

        <div class="col-lg-3 col-md-6">
          <div class="crm-card text-center p-4">
            <img src="https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&auto=format&fit=crop&q=80" 
                 alt="Michael Brown" class="rounded-circle mb-3 mx-auto shadow-sm" style="width: 100px; height: 100px; object-fit: cover;"/>
            <h5 class="fw-bold mb-1">Michael Brown</h5>
            <div class="badge-pill badge-pill-primary mb-2">Healthcare IT Lead</div>
            <p class="text-muted small">Architect of 99.99% high-availability medical record systems.</p>
          </div>
        </div>
      </div>
    </div>

  </main>

  <footer class="crm-footer text-center">
    <div class="container small text-muted">
      &copy; 2026 HealthCRM Solutions. Committed to Clinical Excellence.
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
