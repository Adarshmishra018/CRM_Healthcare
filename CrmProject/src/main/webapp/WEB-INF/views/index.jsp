


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>HealthCRM - Enterprise Clinical Relationship Management</title>
  
  <!-- Bootstrap 5 CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <!-- CRM Design System -->
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>

  <!-- Shared Global Navigation Header -->
  <jsp:include page="header-crm.jsp"/>

  <main class="container py-4 flex-grow-1">

    <!-- Hero Showcase Card -->
    <div class="hero-banner">
      <div class="row align-items-center">
        <div class="col-lg-8">
          <span class="badge-pill badge-pill-success mb-3">
            <i class="bi bi-shield-check"></i> HIPAA Compliant Patient Care Management
          </span>
          <h1>Precision Healthcare Delivery & Patient CRM</h1>
          <p>
            Streamline clinical workflows, synchronize patient diagnostic histories, and manage hospital consultations seamlessly in one intelligent platform.
          </p>
          <div class="d-flex flex-wrap gap-3">
            <a href="${pageContext.request.contextPath}/AddPatient" class="btn-crm btn-crm-primary">
              <i class="bi bi-person-plus-fill"></i> New Patient Intake
            </a>
            <a href="${pageContext.request.contextPath}/PatientList" class="btn-crm btn-crm-outline text-white border-white">
              <i class="bi bi-table"></i> Browse Patient Directory
            </a>
          </div>
        </div>
        <div class="col-lg-4 text-center d-none d-lg-block">
          <img src="${pageContext.request.contextPath}/images/tech3.jpg" alt="Healthcare Technology" 
               class="img-fluid rounded-4 shadow-lg" style="max-height: 220px; width: 100%; object-fit: cover;"
               onerror="this.src='https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=600&auto=format&fit=crop&q=80'"/>
        </div>
      </div>
    </div>

    <!-- Quick Clinical KPI Statistics -->
    <div class="metrics-grid">
      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-blue">
          <i class="bi bi-people"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">1,248</div>
          <div class="stat-label">Total Registered Patients</div>
        </div>
      </div>

      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-emerald">
          <i class="bi bi-heart-pulse"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">94.8%</div>
          <div class="stat-label">Diagnostic Resolution Rate</div>
        </div>
      </div>

      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-amber">
          <i class="bi bi-calendar-check"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">38</div>
          <div class="stat-label">Consultations Scheduled Today</div>
        </div>
      </div>

      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-purple">
          <i class="bi bi-clock-history"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">12 min</div>
          <div class="stat-label">Avg. Patient Triage Time</div>
        </div>
      </div>
    </div>

    <!-- Main Workspace Grid: Left Column, Middle Feed, Right Quick Actions -->
    <div class="row g-4">

      <!-- Left Column: Upcoming Tasks & Clinical Schedule -->
      <div class="col-lg-4 col-md-6">
        <div class="crm-card mb-4">
          <div class="crm-card-header">
            <h4><i class="bi bi-check2-circle text-primary"></i> Pending Doctor Tasks</h4>
            <span class="badge-pill badge-pill-primary">3 Urgent</span>
          </div>
          <div class="d-flex flex-column gap-2">
            <div class="p-3 rounded-3 bg-light border-start border-primary border-4">
              <div class="fw-bold text-dark">Follow up lab report: John Doe</div>
              <div class="small text-muted"><i class="bi bi-clock"></i> Due Today, 4:00 PM • Dr. Emily</div>
            </div>
            <div class="p-3 rounded-3 bg-light border-start border-warning border-4">
              <div class="fw-bold text-dark">Schedule MRI consultation: Sarah Miller</div>
              <div class="small text-muted"><i class="bi bi-clock"></i> Tomorrow, 10:30 AM • Radiology Dept</div>
            </div>
            <div class="p-3 rounded-3 bg-light border-start border-success border-4">
              <div class="fw-bold text-dark">Post-op telemetry review: Michael Brown</div>
              <div class="small text-muted"><i class="bi bi-clock"></i> Completed at 11:15 AM</div>
            </div>
          </div>
        </div>

        <div class="crm-card">
          <div class="crm-card-header">
            <h4><i class="bi bi-bell text-primary"></i> Real-time Activity</h4>
          </div>
          <ul class="list-unstyled mb-0 d-flex flex-column gap-3 small">
            <li class="d-flex gap-2 align-items-start">
              <i class="bi bi-person-check-fill text-success fs-6"></i>
              <div>
                <strong>New patient registered:</strong> Sarah Jenkins was added to Cardiology.
                <div class="text-muted">14 minutes ago</div>
              </div>
            </li>
            <li class="d-flex gap-2 align-items-start">
              <i class="bi bi-file-earmark-medical text-primary fs-6"></i>
              <div>
                <strong>Lab test completed:</strong> CBC Panel for patient #104.
                <div class="text-muted">1 hour ago</div>
              </div>
            </li>
            <li class="d-flex gap-2 align-items-start">
              <i class="bi bi-arrow-repeat text-warning fs-6"></i>
              <div>
                <strong>Prescription renewed:</strong> Dr. Smith approved medication refill.
                <div class="text-muted">3 hours ago</div>
              </div>
            </li>
          </ul>
        </div>
      </div>

      <!-- Middle Column: Active Consultations & Diagnostic Batches -->
      <div class="col-lg-5 col-md-6">
        <div class="crm-card mb-4">
          <div class="crm-card-header">
            <h4><i class="bi bi-hospital text-primary"></i> Current Outpatient Queue</h4>
            <a href="${pageContext.request.contextPath}/PatientList" class="small text-decoration-none fw-bold">View All &rarr;</a>
          </div>
          <div class="crm-table-container">
            <table class="crm-table">
              <thead>
                <tr>
                  <th>Patient</th>
                  <th>Condition</th>
                  <th>Status</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td>
                    <div class="fw-bold">Eleanor Vance</div>
                    <div class="small text-muted">ID: #PT-901</div>
                  </td>
                  <td>Hypertension</td>
                  <td><span class="badge-pill badge-pill-warning">In Triage</span></td>
                </tr>
                <tr>
                  <td>
                    <div class="fw-bold">David Wilson</div>
                    <div class="small text-muted">ID: #PT-902</div>
                  </td>
                  <td>Type 2 Diabetes</td>
                  <td><span class="badge-pill badge-pill-success">Consulted</span></td>
                </tr>
                <tr>
                  <td>
                    <div class="fw-bold">Maria Garcia</div>
                    <div class="small text-muted">ID: #PT-903</div>
                  </td>
                  <td>Asthma Care</td>
                  <td><span class="badge-pill badge-pill-primary">Awaiting Labs</span></td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <div class="crm-card">
          <div class="crm-card-header">
            <h4><i class="bi bi-telephone-inbound text-primary"></i> Primary Care Directory</h4>
          </div>
          <div class="d-flex flex-column gap-2">
            <div class="d-flex justify-content-between align-items-center p-2 rounded hover-bg-light">
              <div>
                <div class="fw-bold">General Triage Desk</div>
                <div class="small text-muted">+1 (800) 555-0199 • Ext. 101</div>
              </div>
              <span class="badge-pill badge-pill-success">24/7 Live</span>
            </div>
            <div class="d-flex justify-content-between align-items-center p-2 rounded hover-bg-light">
              <div>
                <div class="fw-bold">Emergency Cardiology Response</div>
                <div class="small text-muted">+1 (800) 555-0144 • Emergency Unit</div>
              </div>
              <span class="badge-pill badge-pill-primary">On Call</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Right Column: Quick Action Panel -->
      <div class="col-lg-3 col-md-12">
        <div class="crm-card">
          <div class="crm-card-header">
            <h4><i class="bi bi-lightning-charge text-primary"></i> Quick Actions</h4>
          </div>
          <p class="small text-muted mb-3">Execute clinical intake operations directly without navigating away.</p>
          <div class="d-grid gap-2">
            <a href="${pageContext.request.contextPath}/AddPatient" class="btn-crm btn-crm-primary text-center">
              <i class="bi bi-person-plus-fill"></i> Register New Patient
            </a>
            <a href="${pageContext.request.contextPath}/PatientList" class="btn-crm btn-crm-outline text-center">
              <i class="bi bi-card-checklist"></i> Search Patient Registry
            </a>
            <a href="${pageContext.request.contextPath}/ContactUs" class="btn-crm btn-crm-outline text-center">
              <i class="bi bi-envelope-plus"></i> Contact Care Team
            </a>
            <a href="${pageContext.request.contextPath}/Admin" class="btn-crm btn-crm-outline text-center mt-2" style="background: #f1f5f9;">
              <i class="bi bi-gear-wide-connected"></i> Open Admin Panel
            </a>
          </div>

          <div class="mt-4 pt-3 border-top text-center">
            <div class="small text-muted mb-1">Emergency Hospital Dispatch</div>
            <div class="fs-5 fw-bold text-danger"><i class="bi bi-telephone-fill"></i> 911 / 112</div>
          </div>
        </div>
      </div>

    </div>
  </main>

  <!-- Modern Global Footer -->
  <footer class="crm-footer text-center">
    <div class="container">
      <div class="row align-items-center">
        <div class="col-md-6 text-md-start mb-2 mb-md-0">
          <strong>HealthCRM Enterprise</strong> &copy; 2026. Confidential Healthcare Data.
        </div>
        <div class="col-md-6 text-md-end small">
          <a href="${pageContext.request.contextPath}/AboutUs" class="text-muted text-decoration-none me-3">About Platform</a>
          <a href="${pageContext.request.contextPath}/ContactUs" class="text-muted text-decoration-none me-3">Support</a>
          <a href="${pageContext.request.contextPath}/login" class="text-muted text-decoration-none">Staff Login</a>
        </div>
      </div>
    </div>
  </footer>

  <!-- Bootstrap 5 Bundle JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
