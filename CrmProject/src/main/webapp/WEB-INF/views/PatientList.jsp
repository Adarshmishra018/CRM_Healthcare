



<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Patients Registry - HealthCRM</title>

  <!-- Bootstrap 5 & CRM Stylesheet -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>

  <!-- Navigation Header -->
  <jsp:include page="header-crm.jsp"/>

  <main class="container py-4 flex-grow-1">
    
    <!-- Top Action Bar & Page Title -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
      <div>
        <h2 class="fw-bold mb-1"><i class="bi bi-people-fill text-primary"></i> Patient Directory</h2>
        <p class="text-muted mb-0 small">Browse, search, and manage registered patient medical records</p>
      </div>
      <div class="d-flex gap-2">
        <a href="${pageContext.request.contextPath}/AddPatient" class="btn-crm btn-crm-primary">
          <i class="bi bi-person-plus-fill"></i> Add New Patient
        </a>
      </div>
    </div>

    <!-- Filter & Search Bar -->
    <div class="crm-card mb-4 p-3">
      <div class="row g-2 align-items-center">
        <div class="col-md-5">
          <div class="input-group">
            <span class="input-group-text bg-light border-end-0"><i class="bi bi-search text-muted"></i></span>
            <input type="text" id="patientSearchInput" class="form-control border-start-0" placeholder="Search by name, disease, or email..."/>
          </div>
        </div>
        <div class="col-md-3">
          <select class="form-select" id="departmentFilter">
            <option value="">All Clinical Departments</option>
            <option value="Cardiology">Cardiology</option>
            <option value="Neurology">Neurology</option>
            <option value="Orthopedics">Orthopedics</option>
            <option value="Pediatrics">Pediatrics</option>
          </select>
        </div>
        <div class="col-md-4 text-md-end text-muted small">
          Showing <strong>Active Patient Cohorts</strong>
        </div>
      </div>
    </div>

    <!-- Patient Records Table -->
    <div class="crm-table-container">
      <table class="crm-table">
        <thead>
          <tr>
            <th>Patient ID</th>
            <th>Full Legal Name</th>
            <th>Primary Diagnosis / Disease</th>
            <th>Email Address</th>
            <th>Phone Contact</th>
            <th class="text-end">Record Actions</th>
          </tr>
        </thead>
        <tbody id="patientTableBody">
          <!-- Live loop with fallback mock data matching Patients entity fields -->
          <c:choose>
            <c:when test="${not empty patientList}">
              <c:forEach var="p" items="${patientList}">
                <tr>
                  <td><span class="badge bg-secondary-subtle text-secondary fw-bold">#PT-${p.id}</span></td>
                  <td class="fw-semibold text-dark">${p.name}</td>
                  <td><span class="badge-pill badge-pill-primary">${p.disease}</span></td>
                  <td>${p.email}</td>
                  <td>${p.phoneno}</td>
                  <td class="text-end">
                    <button class="btn btn-sm btn-outline-primary"><i class="bi bi-eye"></i> View</button>
                  </td>
                </tr>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <!-- Demonstrative Clinical Patients -->
              <tr>
                <td><span class="badge bg-secondary-subtle text-secondary fw-bold">#PT-101</span></td>
                <td>
                  <div class="fw-bold text-dark">Johnathan Doe</div>
                  <div class="small text-muted">Admitted: Sep 02, 2026</div>
                </td>
                <td><span class="badge-pill badge-pill-primary">Hypertension</span></td>
                <td>john.doe@medicare.org</td>
                <td>+1 (555) 019-2831</td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1"><i class="bi bi-pencil-square"></i></button>
                  <button class="btn btn-sm btn-outline-secondary"><i class="bi bi-file-earmark-medical"></i></button>
                </td>
              </tr>
              <tr>
                <td><span class="badge bg-secondary-subtle text-secondary fw-bold">#PT-102</span></td>
                <td>
                  <div class="fw-bold text-dark">Sarah Jenkins</div>
                  <div class="small text-muted">Admitted: Sep 05, 2026</div>
                </td>
                <td><span class="badge-pill badge-pill-warning">Cardiology Arrhythmia</span></td>
                <td>sarah.jenkins@gmail.com</td>
                <td>+1 (555) 018-9273</td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1"><i class="bi bi-pencil-square"></i></button>
                  <button class="btn btn-sm btn-outline-secondary"><i class="bi bi-file-earmark-medical"></i></button>
                </td>
              </tr>
              <tr>
                <td><span class="badge bg-secondary-subtle text-secondary fw-bold">#PT-103</span></td>
                <td>
                  <div class="fw-bold text-dark">Robert Brown</div>
                  <div class="small text-muted">Admitted: Sep 07, 2026</div>
                </td>
                <td><span class="badge-pill badge-pill-success">Post-Op Recovery</span></td>
                <td>rbrown99@outlook.com</td>
                <td>+1 (555) 014-6621</td>
                <td class="text-end">
                  <button class="btn btn-sm btn-outline-primary me-1"><i class="bi bi-pencil-square"></i></button>
                  <button class="btn btn-sm btn-outline-secondary"><i class="bi bi-file-earmark-medical"></i></button>
                </td>
              </tr>
            </c:otherwise>
          </c:choose>
        </tbody>
      </table>
    </div>

  </main>

  <footer class="crm-footer text-center">
    <div class="container small text-muted">
      &copy; 2026 HealthCRM System. Electronic Health Record (EHR) Compliant.
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
