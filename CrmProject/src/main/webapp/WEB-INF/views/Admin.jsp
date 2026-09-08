

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Administrator Hub - HealthCRM</title>

  <!-- Bootstrap 5 & CRM Stylesheet -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>

  <!-- Admin Navigation Header -->
  <jsp:include page="header-admin.jsp"/>

  <main class="container-fluid px-4 py-4 flex-grow-1">

    <!-- Page Title Bar -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
      <div>
        <h2 class="fw-bold mb-1"><i class="bi bi-speedometer text-primary"></i> Clinical Administration Overview</h2>
        <p class="text-muted mb-0 small">Real-time healthcare facility metrics, patient registrations, and staff operations</p>
      </div>
      <div class="d-flex gap-2">
        <a href="${pageContext.request.contextPath}/AddPatient" class="btn-crm btn-crm-primary">
          <i class="bi bi-person-plus-fill"></i> Add Patient
        </a>
        <a href="${pageContext.request.contextPath}/PatientList" class="btn-crm btn-crm-outline">
          <i class="bi bi-people-fill"></i> View Directory
        </a>
      </div>
    </div>

    <!-- Admin KPI Cards -->
    <div class="metrics-grid">
      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-blue">
          <i class="bi bi-hospital"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">84%</div>
          <div class="stat-label">Bed Occupancy Rate</div>
        </div>
      </div>

      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-emerald">
          <i class="bi bi-person-check"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">312</div>
          <div class="stat-label">Patients Treated (Month)</div>
        </div>
      </div>

      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-amber">
          <i class="bi bi-journal-medical"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">19</div>
          <div class="stat-label">Pending Lab Clearances</div>
        </div>
      </div>

      <div class="stat-card">
        <div class="stat-icon-wrapper stat-icon-purple">
          <i class="bi bi-activity"></i>
        </div>
        <div class="stat-info">
          <div class="stat-value">42</div>
          <div class="stat-label">Physicians On Duty</div>
        </div>
      </div>
    </div>

    <!-- Admin Operations Grid -->
    <div class="row g-4">
      
      <!-- Recent Registrations Feed -->
      <div class="col-lg-8">
        <div class="crm-card">
          <div class="crm-card-header">
            <h4><i class="bi bi-clock-history text-primary"></i> Recent Intake Operations</h4>
            <a href="${pageContext.request.contextPath}/PatientList" class="small text-decoration-none fw-bold">Full Database &rarr;</a>
          </div>

          <div class="crm-table-container">
            <table class="crm-table">
              <thead>
                <tr>
                  <th>Patient Name</th>
                  <th>Disease Category</th>
                  <th>Contact Email</th>
                  <th>Status</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td class="fw-bold">Johnathan Doe</td>
                  <td><span class="badge-pill badge-pill-primary">Hypertension</span></td>
                  <td>john.doe@medicare.org</td>
                  <td><span class="badge-pill badge-pill-success">Registered</span></td>
                </tr>
                <tr>
                  <td class="fw-bold">Sarah Jenkins</td>
                  <td><span class="badge-pill badge-pill-warning">Cardiology</span></td>
                  <td>sarah.jenkins@gmail.com</td>
                  <td><span class="badge-pill badge-pill-success">Registered</span></td>
                </tr>
                <tr>
                  <td class="fw-bold">Robert Brown</td>
                  <td><span class="badge-pill badge-pill-primary">Post-Op Recovery</span></td>
                  <td>rbrown99@outlook.com</td>
                  <td><span class="badge-pill badge-pill-success">Registered</span></td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Quick Administration Shortcuts -->
      <div class="col-lg-4">
        <div class="crm-card mb-4">
          <div class="crm-card-header">
            <h4><i class="bi bi-sliders text-primary"></i> Quick Control Panel</h4>
          </div>
          <div class="d-grid gap-2">
            <a href="${pageContext.request.contextPath}/AddPatient" class="btn-crm btn-crm-outline text-start">
              <i class="bi bi-person-plus text-primary"></i> Register New Patient
            </a>
            <a href="${pageContext.request.contextPath}/PatientList" class="btn-crm btn-crm-outline text-start">
              <i class="bi bi-card-list text-primary"></i> Manage Patient Records
            </a>
            <a href="${pageContext.request.contextPath}/index" class="btn-crm btn-crm-outline text-start">
              <i class="bi bi-window-sidebar text-primary"></i> Visit Hospital Public Site
            </a>
            <a href="${pageContext.request.contextPath}/login" class="btn-crm btn-crm-outline text-start text-danger" style="background: #fff5f5; border-color: #fed7d7;">
              <i class="bi bi-box-arrow-right"></i> End Administrator Session
            </a>
          </div>
        </div>

        <div class="crm-card">
          <div class="crm-card-header">
            <h4><i class="bi bi-shield-check text-success"></i> System Diagnostics</h4>
          </div>
          <ul class="list-unstyled small mb-0 d-flex flex-column gap-2">
            <li class="d-flex justify-content-between">
              <span class="text-muted">Database Connection:</span>
              <strong class="text-success">Connected (MySQL)</strong>
            </li>
            <li class="d-flex justify-content-between">
              <span class="text-muted">Spring Security / Auth:</span>
              <strong class="text-primary">Operational</strong>
            </li>
            <li class="d-flex justify-content-between">
              <span class="text-muted">Server Response:</span>
              <strong class="text-success">24ms</strong>
            </li>
          </ul>
        </div>
      </div>

    </div>

  </main>

  <footer class="crm-footer text-center">
    <div class="container small text-muted">
      &copy; 2026 HealthCRM Enterprise. Secure Administrative Console.
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
