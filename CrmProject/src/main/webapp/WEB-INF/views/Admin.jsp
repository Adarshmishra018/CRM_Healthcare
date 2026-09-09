<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin Executive Center - HealthCRM</title>

  <!-- Bootstrap 5, Icons & Master CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>

  <style>
    .kpi-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
      gap: 16px;
      margin-bottom: 24px;
    }
    .kpi-card {
      background: #ffffff;
      border: 1px solid var(--surface-border);
      border-radius: var(--radius-md);
      padding: 16px 20px;
      display: flex;
      align-items: center;
      gap: 16px;
      box-shadow: var(--shadow-sm);
      transition: var(--transition);
    }
    .kpi-card:hover { transform: translateY(-2px); box-shadow: var(--shadow-md); }
    .kpi-icon {
      width: 48px;
      height: 48px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.4rem;
    }
    .nav-tabs .nav-link {
      font-weight: 600;
      color: #64748b;
      border: none;
      padding: 12px 20px;
      border-bottom: 2px solid transparent;
    }
    .nav-tabs .nav-link.active {
      color: var(--primary);
      border-bottom: 2px solid var(--primary);
      background: transparent;
    }
    .action-btn-group { display: flex; gap: 4px; justify-content: flex-end; }
  </style>
</head>
<body>

  <!-- Admin Header -->
  <jsp:include page="header-admin.jsp"/>

  <main class="container-fluid px-4 py-4 flex-grow-1">

    <!-- Top Banner -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
      <div>
        <h2 class="fw-bold mb-1"><i class="bi bi-speedometer2 text-primary"></i> Administrative Command Center</h2>
        <p class="text-muted mb-0 small">Real-time facility KPIs, credentialing, patient lifecycle, and financial metrics</p>
      </div>
      <div class="d-flex gap-2">
        <button class="btn btn-sm btn-outline-secondary" onclick="loadDashboard()">
          <i class="bi bi-arrow-clockwise"></i> Refresh Data
        </button>
      </div>
    </div>

    <!-- 8 KPI METRICS -->
    <div class="kpi-grid">
      <!-- 1. Total Patients -->
      <div class="kpi-card">
        <div class="kpi-icon bg-primary-subtle text-primary"><i class="bi bi-people-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="kpi-totalPatients">--</div>
          <div class="small text-muted fw-semibold">Total Patients</div>
        </div>
      </div>

      <!-- 2. Total Doctors -->
      <div class="kpi-card">
        <div class="kpi-icon bg-info-subtle text-info"><i class="bi bi-person-badge-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="kpi-totalDoctors">--</div>
          <div class="small text-muted fw-semibold">Total Doctors</div>
        </div>
      </div>

      <!-- 3. Today's Appointments -->
      <div class="kpi-card">
        <div class="kpi-icon bg-warning-subtle text-warning"><i class="bi bi-calendar2-day-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="kpi-todayAppointments">--</div>
          <div class="small text-muted fw-semibold">Today's Appointments</div>
        </div>
      </div>

      <!-- 4. Pending Appointments -->
      <div class="kpi-card">
        <div class="kpi-icon bg-secondary-subtle text-secondary"><i class="bi bi-hourglass-split"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="kpi-pendingAppointments">--</div>
          <div class="small text-muted fw-semibold">Pending Appointments</div>
        </div>
      </div>

      <!-- 5. Completed Appointments -->
      <div class="kpi-card">
        <div class="kpi-icon bg-success-subtle text-success"><i class="bi bi-check2-all"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="kpi-completedAppointments">--</div>
          <div class="small text-muted fw-semibold">Completed Appointments</div>
        </div>
      </div>

      <!-- 6. Cancelled Appointments -->
      <div class="kpi-card">
        <div class="kpi-icon bg-danger-subtle text-danger"><i class="bi bi-x-circle-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="kpi-cancelledAppointments">--</div>
          <div class="small text-muted fw-semibold">Cancelled Appointments</div>
        </div>
      </div>

      <!-- 7. Total Revenue -->
      <div class="kpi-card">
        <div class="kpi-icon bg-success-subtle text-success"><i class="bi bi-currency-dollar"></i></div>
        <div>
          <div class="fs-4 fw-bold text-success" id="kpi-totalRevenue">--</div>
          <div class="small text-muted fw-semibold">Total Revenue</div>
        </div>
      </div>

      <!-- 8. Pending Payments -->
      <div class="kpi-card">
        <div class="kpi-icon bg-danger-subtle text-danger"><i class="bi bi-clock-history"></i></div>
        <div>
          <div class="fs-4 fw-bold text-danger" id="kpi-pendingPayments">--</div>
          <div class="small text-muted fw-semibold">Pending Payments</div>
        </div>
      </div>
    </div>

    <!-- MANAGEMENT WORKSPACES TABS -->
    <div class="crm-card">
      <ul class="nav nav-tabs mb-3" id="adminTabs" role="tablist">
        <li class="nav-item">
          <button class="nav-link active" id="patients-tab" data-bs-toggle="tab" data-bs-target="#patients-pane">
            <i class="bi bi-people-fill me-1"></i> Patient Management
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="doctors-tab" data-bs-toggle="tab" data-bs-target="#doctors-pane">
            <i class="bi bi-person-badge-fill me-1"></i> Doctor Management
          </button>
        </li>
      </ul>

      <div class="tab-content" id="adminTabContent">

        <!-- ==========================================
             TAB 1: PATIENTS MANAGEMENT
             ========================================== -->
        <div class="tab-pane fade show active" id="patients-pane">
          <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
            <div class="input-group" style="max-width: 350px;">
              <span class="input-group-text bg-light"><i class="bi bi-search"></i></span>
              <input type="text" id="patientSearchInput" class="form-control" placeholder="Search patient..." onkeyup="searchPatients()"/>
            </div>
            <button class="btn btn-primary" onclick="openCreatePatientModal()">
              <i class="bi bi-person-plus-fill me-1"></i> Create Patient
            </button>
          </div>

          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>ID</th>
                  <th>Patient Name</th>
                  <th>Disease / Condition</th>
                  <th>Email</th>
                  <th>Phone</th>
                  <th>Status</th>
                  <th class="text-end">Actions</th>
                </tr>
              </thead>
              <tbody id="patientTableBody">
                <!-- Populated via API -->
              </tbody>
            </table>
          </div>
        </div>

        <!-- ==========================================
             TAB 2: DOCTORS MANAGEMENT
             ========================================== -->
        <div class="tab-pane fade" id="doctors-pane">
          <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
            <div class="d-flex gap-2">
              <div class="input-group" style="max-width: 300px;">
                <span class="input-group-text bg-light"><i class="bi bi-search"></i></span>
                <input type="text" id="doctorSearchInput" class="form-control" placeholder="Search doctor..." onkeyup="searchDoctors()"/>
              </div>
              <select id="doctorStatusFilter" class="form-select" style="width: 150px;" onchange="loadDoctors()">
                <option value="">All Statuses</option>
                <option value="PENDING">PENDING</option>
                <option value="APPROVED">APPROVED</option>
                <option value="REJECTED">REJECTED</option>
                <option value="INACTIVE">INACTIVE</option>
              </select>
            </div>
            <button class="btn btn-primary" onclick="openCreateDoctorModal()">
              <i class="bi bi-plus-circle me-1"></i> Create Doctor
            </button>
          </div>

          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>ID</th>
                  <th>Doctor Name</th>
                  <th>Specialization</th>
                  <th>License No.</th>
                  <th>Fee ($)</th>
                  <th>Status</th>
                  <th class="text-end">Actions</th>
                </tr>
              </thead>
              <tbody id="doctorTableBody">
                <!-- Populated via API -->
              </tbody>
            </table>
          </div>
        </div>

      </div>
    </div>
  </main>

  <!-- ==========================================
       MODALS SECTION
       ========================================== -->

  <!-- PATIENT CREATE / EDIT MODAL -->
  <div class="modal fade" id="patientModal" tabindex="-1">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="patientModalTitle">Create Patient</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" id="pm-id"/>
          <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" id="pm-name" class="form-control" required/>
          </div>
          <div class="mb-3">
            <label class="form-label">Disease / Diagnosis</label>
            <input type="text" id="pm-disease" class="form-control" required/>
          </div>
          <div class="mb-3" id="pm-email-group">
            <label class="form-label">Email</label>
            <input type="email" id="pm-email" class="form-control" required/>
          </div>
          <div class="mb-3" id="pm-pass-group">
            <label class="form-label">Password</label>
            <input type="password" id="pm-password" class="form-control"/>
          </div>
          <div class="mb-3">
            <label class="form-label">Phone Number</label>
            <input type="tel" id="pm-phoneno" class="form-control" required/>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="button" class="btn btn-primary" onclick="savePatient()">Save Patient</button>
        </div>
      </div>
    </div>
  </div>

  <!-- PATIENT VIEW MODAL -->
  <div class="modal fade" id="patientViewModal" tabindex="-1">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">Patient Profile</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body" id="patientViewBody"></div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- DOCTOR CREATE / EDIT MODAL -->
  <div class="modal fade" id="doctorModal" tabindex="-1">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="doctorModalTitle">Create Doctor</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <input type="hidden" id="dm-id"/>
          <div class="mb-2">
            <label class="form-label">Full Name</label>
            <input type="text" id="dm-name" class="form-control" placeholder="Dr. John Doe" required/>
          </div>
          <div class="row g-2 mb-2">
            <div class="col-6">
              <label class="form-label">Specialization</label>
              <input type="text" id="dm-specialization" class="form-control" placeholder="Cardiologist" required/>
            </div>
            <div class="col-6">
              <label class="form-label">Department</label>
              <input type="text" id="dm-department" class="form-control" placeholder="Cardiology" required/>
            </div>
          </div>
          <div class="mb-2" id="dm-email-group">
            <label class="form-label">Email</label>
            <input type="email" id="dm-email" class="form-control" required/>
          </div>
          <div class="row g-2 mb-2">
            <div class="col-6">
              <label class="form-label">Phone Number</label>
              <input type="tel" id="dm-phoneno" class="form-control" required/>
            </div>
            <div class="col-6">
              <label class="form-label">License Number</label>
              <input type="text" id="dm-license" class="form-control" placeholder="MED-001" required/>
            </div>
          </div>
          <div class="row g-2 mb-2">
            <div class="col-6">
              <label class="form-label">Experience (Yrs)</label>
              <input type="number" id="dm-experience" class="form-control" value="5"/>
            </div>
            <div class="col-6">
              <label class="form-label">Consultation Fee ($)</label>
              <input type="number" id="dm-fee" class="form-control" value="120"/>
            </div>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="button" class="btn btn-primary" onclick="saveDoctor()">Save Doctor</button>
        </div>
      </div>
    </div>
  </div>

  <!-- DOCTOR VIEW MODAL -->
  <div class="modal fade" id="doctorViewModal" tabindex="-1">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title">Doctor Credentials</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body" id="doctorViewBody"></div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- Footer -->
  <footer class="crm-footer text-center">
    <div class="container small text-muted">&copy; 2026 HealthCRM Executive Console.</div>
  </footer>

  <!-- Bootstrap 5 JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- ==========================================
       JAVASCRIPT: REST API CONSUMPTION
       ========================================== -->
  <script>
    const API_BASE = '${pageContext.request.contextPath}/api/admin';

    document.addEventListener('DOMContentLoaded', () => {
      loadDashboard();
    });

    function loadDashboard() {
      loadMetrics();
      loadPatients();
      loadDoctors();
    }

    // 1. LOAD 8 METRICS
    async function loadMetrics() {
      try {
        const res = await fetch(`\${API_BASE}/metrics`);
        const json = await res.json();
        if (json.success) {
          const d = json.data;
          document.getElementById('kpi-totalPatients').innerText = d.totalPatients;
          document.getElementById('kpi-totalDoctors').innerText = d.totalDoctors;
          document.getElementById('kpi-todayAppointments').innerText = d.todayAppointments;
          document.getElementById('kpi-pendingAppointments').innerText = d.pendingAppointments;
          document.getElementById('kpi-completedAppointments').innerText = d.completedAppointments;
          document.getElementById('kpi-cancelledAppointments').innerText = d.cancelledAppointments;
          document.getElementById('kpi-totalRevenue').innerText = '$' + Number(d.totalRevenue).toLocaleString();
          document.getElementById('kpi-pendingPayments').innerText = '$' + Number(d.pendingPayments).toLocaleString();
        }
      } catch (err) { console.error('Error fetching metrics', err); }
    }

    // 2. PATIENT ACTIONS
    async function loadPatients(search = '') {
      try {
        const url = search ? `\${API_BASE}/patients?search=\${encodeURIComponent(search)}` : `\${API_BASE}/patients`;
        const res = await fetch(url);
        const json = await res.json();
        const tbody = document.getElementById('patientTableBody');
        tbody.innerHTML = '';
        if (!json.data || json.data.length === 0) {
          tbody.innerHTML = '<tr><td colspan="7" class="text-center text-muted py-3">No patients found</td></tr>';
          return;
        }
        json.data.forEach(p => {
          const isActive = (p.status || 'Active').toLowerCase() === 'active';
          tbody.innerHTML += `
            <tr>
              <td><strong>#PT-\${p.id}</strong></td>
              <td>\${p.name}</td>
              <td><span class="badge bg-light text-dark border">\${p.disease}</span></td>
              <td>\${p.email}</td>
              <td>\${p.phoneno}</td>
              <td>
                <span class="badge \${isActive ? 'bg-success' : 'bg-secondary'}">\${p.status || 'Active'}</span>
              </td>
              <td>
                <div class="action-btn-group">
                  <button class="btn btn-sm btn-outline-info" title="View" onclick="viewPatient(\${p.id})"><i class="bi bi-eye"></i></button>
                  <button class="btn btn-sm btn-outline-primary" title="Update" onclick="editPatient(\${p.id})"><i class="bi bi-pencil"></i></button>
                  <button class="btn btn-sm \${isActive ? 'btn-outline-warning' : 'btn-outline-success'}" title="\${isActive ? 'Deactivate' : 'Activate'}" onclick="togglePatient(\${p.id})">
                    <i class="bi \${isActive ? 'bi-pause-circle' : 'bi-play-circle'}"></i>
                  </button>
                  <button class="btn btn-sm btn-outline-danger" title="Delete" onclick="deletePatient(\${p.id})"><i class="bi bi-trash"></i></button>
                </div>
              </td>
            </tr>
          `;
        });
      } catch (e) { console.error(e); }
    }

    function searchPatients() {
      const q = document.getElementById('patientSearchInput').value;
      loadPatients(q);
    }

    function openCreatePatientModal() {
      document.getElementById('patientModalTitle').innerText = 'Create Patient';
      document.getElementById('pm-id').value = '';
      document.getElementById('pm-name').value = '';
      document.getElementById('pm-disease').value = '';
      document.getElementById('pm-email').value = '';
      document.getElementById('pm-password').value = '';
      document.getElementById('pm-phoneno').value = '';
      document.getElementById('pm-email-group').style.display = 'block';
      document.getElementById('pm-pass-group').style.display = 'block';
      new bootstrap.Modal(document.getElementById('patientModal')).show();
    }

    async function editPatient(id) {
      const res = await fetch(`\${API_BASE}/patients/\${id}`);
      const json = await res.json();
      if (json.success) {
        const p = json.data;
        document.getElementById('patientModalTitle').innerText = 'Update Patient';
        document.getElementById('pm-id').value = p.id;
        document.getElementById('pm-name').value = p.name;
        document.getElementById('pm-disease').value = p.disease;
        document.getElementById('pm-phoneno').value = p.phoneno;
        document.getElementById('pm-email-group').style.display = 'none';
        document.getElementById('pm-pass-group').style.display = 'none';
        new bootstrap.Modal(document.getElementById('patientModal')).show();
      }
    }

    async function savePatient() {
      const id = document.getElementById('pm-id').value;
      const body = {
        name: document.getElementById('pm-name').value,
        disease: document.getElementById('pm-disease').value,
        phoneno: document.getElementById('pm-phoneno').value
      };
      let url = `\${API_BASE}/patients`;
      let method = 'POST';
      if (id) {
        url += `/\${id}`;
        method = 'PUT';
      } else {
        body.email = document.getElementById('pm-email').value;
        body.password = document.getElementById('pm-password').value;
      }
      const res = await fetch(url, {
        method,
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body)
      });
      const json = await res.json();
      if (json.success) {
        bootstrap.Modal.getInstance(document.getElementById('patientModal')).hide();
        loadPatients();
        loadMetrics();
      } else {
        alert(json.message || 'Error saving patient');
      }
    }

    async function viewPatient(id) {
      const res = await fetch(`\${API_BASE}/patients/\${id}`);
      const json = await res.json();
      if (json.success) {
        const p = json.data;
        document.getElementById('patientViewBody').innerHTML = `
          <ul class="list-group list-group-flush">
            <li class="list-group-item"><strong>Patient ID:</strong> #PT-\${p.id}</li>
            <li class="list-group-item"><strong>Full Name:</strong> \${p.name}</li>
            <li class="list-group-item"><strong>Condition:</strong> \${p.disease}</li>
            <li class="list-group-item"><strong>Email:</strong> \${p.email}</li>
            <li class="list-group-item"><strong>Phone:</strong> \${p.phoneno}</li>
            <li class="list-group-item"><strong>Status:</strong> <span class="badge bg-primary">\${p.status || 'Active'}</span></li>
          </ul>
        `;
        new bootstrap.Modal(document.getElementById('patientViewModal')).show();
      }
    }

    async function togglePatient(id) {
      await fetch(`\${API_BASE}/patients/\${id}/toggle-status`, { method: 'PATCH' });
      loadPatients();
      loadMetrics();
    }

    async function deletePatient(id) {
      if (confirm('Are you sure you want to delete this patient?')) {
        await fetch(`\${API_BASE}/patients/\${id}`, { method: 'DELETE' });
        loadPatients();
        loadMetrics();
      }
    }

    // 3. DOCTOR ACTIONS
    async function loadDoctors(search = '') {
      try {
        const st = document.getElementById('doctorStatusFilter').value;
        let url = `\${API_BASE}/doctors?`;
        if (search) url += `search=\${encodeURIComponent(search)}&`;
        if (st) url += `status=\${encodeURIComponent(st)}&`;
        const res = await fetch(url);
        const json = await res.json();
        const tbody = document.getElementById('doctorTableBody');
        tbody.innerHTML = '';
        if (!json.data || json.data.length === 0) {
          tbody.innerHTML = '<tr><td colspan="7" class="text-center text-muted py-3">No doctors found</td></tr>';
          return;
        }
        json.data.forEach(d => {
          let badgeColor = 'bg-secondary';
          if (d.status === 'APPROVED') badgeColor = 'bg-success';
          if (d.status === 'PENDING') badgeColor = 'bg-warning text-dark';
          if (d.status === 'REJECTED') badgeColor = 'bg-danger';

          tbody.innerHTML += `
            <tr>
              <td><strong>#DOC-\${d.id}</strong></td>
              <td><strong>\${d.name}</strong><br><small class="text-muted">\${d.email}</small></td>
              <td>\${d.specialization} <span class="text-muted small">(\${d.department})</span></td>
              <td><code>\${d.licenseNumber}</code></td>
              <td>$\${d.consultationFee}</td>
              <td><span class="badge \${badgeColor}">\${d.status}</span></td>
              <td>
                <div class="action-btn-group">
                  \${d.status === 'PENDING' || d.status === 'REJECTED' ? `
                    <button class="btn btn-sm btn-success" title="Approve" onclick="approveDoctor(\${d.id})"><i class="bi bi-check-lg"></i></button>
                  ` : ''}
                  \${d.status === 'PENDING' || d.status === 'APPROVED' ? `
                    <button class="btn btn-sm btn-danger" title="Reject" onclick="rejectDoctor(\${d.id})"><i class="bi bi-x-lg"></i></button>
                  ` : ''}
                  <button class="btn btn-sm btn-outline-info" title="View" onclick="viewDoctor(\${d.id})"><i class="bi bi-eye"></i></button>
                  <button class="btn btn-sm btn-outline-primary" title="Update" onclick="editDoctor(\${d.id})"><i class="bi bi-pencil"></i></button>
                  <button class="btn btn-sm btn-outline-warning" title="Deactivate/Activate" onclick="toggleDoctor(\${d.id})">
                    <i class="bi bi-power"></i>
                  </button>
                  <button class="btn btn-sm btn-outline-danger" title="Delete" onclick="deleteDoctor(\${d.id})"><i class="bi bi-trash"></i></button>
                </div>
              </td>
            </tr>
          `;
        });
      } catch (e) { console.error(e); }
    }

    function searchDoctors() {
      const q = document.getElementById('doctorSearchInput').value;
      loadDoctors(q);
    }

    function openCreateDoctorModal() {
      document.getElementById('doctorModalTitle').innerText = 'Create Doctor';
      document.getElementById('dm-id').value = '';
      document.getElementById('dm-name').value = '';
      document.getElementById('dm-specialization').value = '';
      document.getElementById('dm-department').value = '';
      document.getElementById('dm-email').value = '';
      document.getElementById('dm-phoneno').value = '';
      document.getElementById('dm-license').value = '';
      document.getElementById('dm-experience').value = '5';
      document.getElementById('dm-fee').value = '120';
      document.getElementById('dm-email-group').style.display = 'block';
      new bootstrap.Modal(document.getElementById('doctorModal')).show();
    }

    async function editDoctor(id) {
      const res = await fetch(`\${API_BASE}/doctors/\${id}`);
      const json = await res.json();
      if (json.success) {
        const d = json.data;
        document.getElementById('doctorModalTitle').innerText = 'Update Doctor';
        document.getElementById('dm-id').value = d.id;
        document.getElementById('dm-name').value = d.name;
        document.getElementById('dm-specialization').value = d.specialization;
        document.getElementById('dm-department').value = d.department;
        document.getElementById('dm-phoneno').value = d.phoneno;
        document.getElementById('dm-license').value = d.licenseNumber;
        document.getElementById('dm-experience').value = d.experienceYears;
        document.getElementById('dm-fee').value = d.consultationFee;
        document.getElementById('dm-email-group').style.display = 'none';
        new bootstrap.Modal(document.getElementById('doctorModal')).show();
      }
    }

    async function saveDoctor() {
      const id = document.getElementById('dm-id').value;
      const body = {
        name: document.getElementById('dm-name').value,
        specialization: document.getElementById('dm-specialization').value,
        department: document.getElementById('dm-department').value,
        phoneno: document.getElementById('dm-phoneno').value,
        licenseNumber: document.getElementById('dm-license').value,
        experienceYears: parseInt(document.getElementById('dm-experience').value) || 1,
        consultationFee: parseFloat(document.getElementById('dm-fee').value) || 100.0
      };
      let url = `\${API_BASE}/doctors`;
      let method = 'POST';
      if (id) {
        url += `/\${id}`;
        method = 'PUT';
      } else {
        body.email = document.getElementById('dm-email').value;
      }
      const res = await fetch(url, {
        method,
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body)
      });
      const json = await res.json();
      if (json.success) {
        bootstrap.Modal.getInstance(document.getElementById('doctorModal')).hide();
        loadDoctors();
        loadMetrics();
      } else {
        alert(json.message || 'Error saving doctor');
      }
    }

    async function viewDoctor(id) {
      const res = await fetch(`\${API_BASE}/doctors/\${id}`);
      const json = await res.json();
      if (json.success) {
        const d = json.data;
        document.getElementById('doctorViewBody').innerHTML = `
          <ul class="list-group list-group-flush">
            <li class="list-group-item"><strong>Doctor ID:</strong> #DOC-\${d.id}</li>
            <li class="list-group-item"><strong>Full Name:</strong> \${d.name}</li>
            <li class="list-group-item"><strong>Specialization:</strong> \${d.specialization}</li>
            <li class="list-group-item"><strong>Department:</strong> \${d.department}</li>
            <li class="list-group-item"><strong>Email:</strong> \${d.email}</li>
            <li class="list-group-item"><strong>Phone:</strong> \${d.phoneno}</li>
            <li class="list-group-item"><strong>License Number:</strong> <code>\${d.licenseNumber}</code></li>
            <li class="list-group-item"><strong>Experience:</strong> \${d.experienceYears} Years</li>
            <li class="list-group-item"><strong>Consultation Fee:</strong> $\${d.consultationFee}</li>
            <li class="list-group-item"><strong>Approval Status:</strong> <span class="badge bg-primary">\${d.status}</span></li>
          </ul>
        `;
        new bootstrap.Modal(document.getElementById('doctorViewModal')).show();
      }
    }

    async function approveDoctor(id) {
      await fetch(`\${API_BASE}/doctors/\${id}/approve`, { method: 'PATCH' });
      loadDoctors();
    }

    async function rejectDoctor(id) {
      await fetch(`\${API_BASE}/doctors/\${id}/reject`, { method: 'PATCH' });
      loadDoctors();
    }

    async function toggleDoctor(id) {
      await fetch(`\${API_BASE}/doctors/\${id}/toggle-status`, { method: 'PATCH' });
      loadDoctors();
    }

    async function deleteDoctor(id) {
      if (confirm('Are you sure you want to remove this doctor?')) {
        await fetch(`\${API_BASE}/doctors/\${id}`, { method: 'DELETE' });
        loadDoctors();
        loadMetrics();
      }
    }
  </script>
</body>
</html>
