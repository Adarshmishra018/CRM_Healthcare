




<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<header class="crm-navbar" style="border-bottom: 2px solid #0284c7;">
  <div class="container-fluid px-4">
    <nav class="navbar navbar-expand-lg navbar-light py-2">
      <a class="navbar-brand" href="${pageContext.request.contextPath}/Admin">
        <img src="${pageContext.request.contextPath}/images/crmlogo.png" alt="Admin CRM Logo" onerror="this.src='https://cdn-icons-png.flaticon.com/512/3135/3135715.png'"/>
        <div>
          <span style="font-size: 1.15rem; font-weight: 800; color: #0f172a;">HealthCRM Portal</span>
          <div style="font-size: 0.72rem; color: #64748b; font-weight: 500;">Clinical Administration Workspace</div>
        </div>
      </a>

      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbarContent">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse" id="adminNavbarContent">
        <ul class="navbar-nav me-auto ms-4 mb-2 mb-lg-0 gap-1">
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/Admin">
              <i class="bi bi-grid-1x2-fill"></i> Overview
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/PatientList">
              <i class="bi bi-people-fill"></i> Patients Directory
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/AddPatient">
              <i class="bi bi-person-plus"></i> New Intake
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/index">
              <i class="bi bi-globe"></i> Public Portal
            </a>
          </li>
        </ul>

        <!-- Right Side: Administrator Profile & Logout -->
        <div class="d-flex align-items-center gap-3">
          <div class="d-flex align-items-center gap-2 px-3 py-1 bg-light rounded-pill border">
            <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center" style="width: 32px; height: 32px; font-weight: 700; font-size: 0.85rem;">
              AD
            </div>
            <div class="text-start">
              <div style="font-size: 0.85rem; font-weight: 700; color: #0f172a; line-height: 1.1;">Administrator</div>
              <div style="font-size: 0.72rem; color: #10b981; font-weight: 600;">Active Session</div>
            </div>
          </div>

          <a href="${pageContext.request.contextPath}/login" class="btn-crm btn-crm-outline" style="color: #ef4444; border-color: #fecaca; background: #fff5f5;">
            <i class="bi bi-box-arrow-right"></i> Log Out
          </a>
        </div>
      </div>
    </nav>
  </div>
</header>
