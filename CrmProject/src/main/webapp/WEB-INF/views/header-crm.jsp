


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<header class="crm-navbar">
  <div class="container">
    <nav class="navbar navbar-expand-lg navbar-light py-2">
      <!-- Brand Logo & Title -->
      <a class="navbar-brand" href="${pageContext.request.contextPath}/index">
        <img src="${pageContext.request.contextPath}/images/crmlogo.png" alt="HealthCRM Logo" onerror="this.src='https://cdn-icons-png.flaticon.com/512/2966/2966327.png'"/>
        <span>HealthCRM</span>
        <span class="brand-badge">Healthcare v2.0</span>
      </a>

      <!-- Mobile Toggle -->
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#crmNavbarContent">
        <span class="navbar-toggler-icon"></span>
      </button>

      <!-- Navigation Links -->
      <div class="collapse navbar-collapse" id="crmNavbarContent">
        <ul class="navbar-nav me-auto ms-lg-4 mb-2 mb-lg-0 gap-1">
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/index">
              <i class="bi bi-speedometer2"></i> Dashboard
            </a>
          </li>

          <!-- Specialities Mega Dropdown -->
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" id="specialityDropdown" role="button" data-bs-toggle="dropdown">
              <i class="bi bi-heart-pulse"></i> Specialities
            </a>
            <ul class="dropdown-menu shadow-sm">
              <li><h6 class="dropdown-header text-uppercase">Clinical Departments</h6></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-person-badge"></i> Physicians</a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-heart"></i> Cardiologists</a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-activity"></i> Dermatologists</a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-cpu"></i> Neurologists</a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-capsule"></i> Oncologists</a></li>
            </ul>
          </li>

          <!-- Diagnostic Tests Dropdown -->
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" id="testsDropdown" role="button" data-bs-toggle="dropdown">
              <i class="bi bi-clipboard2-pulse"></i> Diagnostics
            </a>
            <ul class="dropdown-menu shadow-sm">
              <li><h6 class="dropdown-header text-uppercase">Laboratory & Scans</h6></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-droplet"></i> Blood Tests</a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-radioactive"></i> X-Ray & MRI</a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-soundwave"></i> CT Scan & Ultrasound</a></li>
              <li><a class="dropdown-item" href="${pageContext.request.contextPath}/index"><i class="bi bi-graph-up"></i> ECG / EKG</a></li>
            </ul>
          </li>

          <li class="nav-item">
            <a class="nav-link text-primary fw-semibold" href="${pageContext.request.contextPath}/PatientDashboard">
              <i class="bi bi-person-heart"></i> Patient Portal
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link text-info fw-semibold" href="${pageContext.request.contextPath}/DoctorDashboard">
              <i class="bi bi-hospital"></i> Doctor Workspace
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/AboutUs">
              <i class="bi bi-info-circle"></i> About
            </a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/ContactUs">
              <i class="bi bi-chat-dots"></i> Support
            </a>
          </li>
        </ul>

        <!-- Right Side CTAs -->
        <div class="d-flex align-items-center gap-2">
          <a href="${pageContext.request.contextPath}/PatientDashboard" class="btn-crm btn-crm-outline">
            <i class="bi bi-person-circle"></i> My Portal
          </a>
          <a href="${pageContext.request.contextPath}/login" class="btn-crm btn-crm-outline">
            <i class="bi bi-box-arrow-in-right"></i> Sign In
          </a>
          <a href="${pageContext.request.contextPath}/AddPatient" class="btn-crm btn-crm-primary">
            <i class="bi bi-person-plus-fill"></i> Register Patient
          </a>
        </div>
      </div>
    </nav>
  </div>
</header>
