<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Doctor Clinical Workspace - HealthCRM</title>

  <!-- Bootstrap 5, Icons & Master CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>

  <style>
    .doctor-hero-card {
      background: linear-gradient(135deg, #075985 0%, #0284c7 60%, #0d9488 100%);
      color: #ffffff;
      border-radius: var(--radius-lg);
      padding: 28px 32px;
      margin-bottom: 24px;
      box-shadow: var(--shadow-lg);
    }
    .doctor-avatar {
      width: 90px;
      height: 90px;
      border-radius: 50%;
      border: 3px solid rgba(255,255,255,0.8);
      object-fit: cover;
      background: #ffffff;
    }
    .kpi-grid-6 {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 16px;
      margin-bottom: 24px;
    }
    .kpi-stat-card {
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
    .kpi-stat-card:hover { transform: translateY(-2px); box-shadow: var(--shadow-md); }
    .kpi-icon {
      width: 48px;
      height: 48px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.4rem;
    }
    .timeline {
      position: relative;
      border-left: 2px solid #0284c7;
      padding-left: 20px;
      margin-left: 10px;
    }
    .timeline-item {
      position: relative;
      margin-bottom: 20px;
    }
    .timeline-item::before {
      content: '';
      position: absolute;
      left: -26px;
      top: 4px;
      width: 12px;
      height: 12px;
      border-radius: 50%;
      background: #0284c7;
      border: 2px solid white;
    }
    .badge-fee {
      background: #ecfdf5;
      color: #059669;
      font-weight: 700;
      padding: 4px 10px;
      border-radius: 20px;
    }
  </style>
</head>
<body>

  <!-- Navigation Bar -->
  <jsp:include page="header-crm.jsp"/>

  <main class="container-fluid px-4 py-4 flex-grow-1">

    <!-- DOCTOR PROFILE HERO BAR -->
    <div class="doctor-hero-card">
      <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-4">
        <div class="d-flex align-items-center gap-3">
          <img id="doc-profilePic" src="https://cdn-icons-png.flaticon.com/512/3774/3774299.png" class="doctor-avatar" alt="Doctor Photo"/>
          <div>
            <div class="d-flex align-items-center gap-2">
              <h2 class="fw-bold mb-0" id="doc-name">Dr. Rahul Sharma</h2>
              <span class="badge bg-light text-dark fw-semibold" id="doc-specialization">Cardiologist</span>
            </div>
            <div class="opacity-90 small mt-1" id="doc-qualification">MBBS, MD (Cardiology), FACC • 12 Years Experience</div>
            <div class="small mt-1 opacity-75">
              <i class="bi bi-hospital me-1"></i><span id="doc-hospital">Apollo Heart Center</span> &nbsp;|&nbsp; 
              <i class="bi bi-geo-alt me-1"></i><span id="doc-clinicAddress">Suite 402, Metro Medical Chambers, MG Road</span>
            </div>
          </div>
        </div>

        <div class="text-md-end">
          <div class="badge bg-white text-dark p-2 px-3 fs-6 rounded-pill mb-2">
            Consultation Fee: <strong class="text-success" id="doc-consultationFee">₹800</strong>
          </div>
          <div class="small opacity-90">
            <i class="bi bi-calendar-check me-1"></i><span id="doc-availableDays">Monday, Wednesday, Friday</span><br/>
            <i class="bi bi-clock me-1"></i><span id="doc-availableTime">10:00 AM - 02:00 PM</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 6 KPI METRICS -->
    <div class="kpi-grid-6">
      <div class="kpi-stat-card">
        <div class="kpi-icon bg-info-subtle text-info"><i class="bi bi-calendar-day-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="doc-kpi-today">--</div>
          <div class="small text-muted fw-semibold">Today's Consultations</div>
        </div>
      </div>

      <div class="kpi-stat-card">
        <div class="kpi-icon bg-primary-subtle text-primary"><i class="bi bi-calendar-week-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="doc-kpi-upcoming">--</div>
          <div class="small text-muted fw-semibold">Upcoming Appointments</div>
        </div>
      </div>

      <div class="kpi-stat-card">
        <div class="kpi-icon bg-success-subtle text-success"><i class="bi bi-people-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="doc-kpi-patients">--</div>
          <div class="small text-muted fw-semibold">Total Patients Treated</div>
        </div>
      </div>

      <div class="kpi-stat-card">
        <div class="kpi-icon bg-teal-subtle text-success" style="background:#ccfbf1;"><i class="bi bi-check2-circle"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="doc-kpi-completed">--</div>
          <div class="small text-muted fw-semibold">Completed Consults</div>
        </div>
      </div>

      <div class="kpi-stat-card">
        <div class="kpi-icon bg-warning-subtle text-warning"><i class="bi bi-hourglass-split"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="doc-kpi-pending">--</div>
          <div class="small text-muted fw-semibold">Pending Queue</div>
        </div>
      </div>

      <div class="kpi-stat-card">
        <div class="kpi-icon bg-success-subtle text-success"><i class="bi bi-currency-rupee"></i></div>
        <div>
          <div class="fs-4 fw-bold text-success" id="doc-kpi-revenue">₹0</div>
          <div class="small text-muted fw-semibold">Total Earnings (₹)</div>
        </div>
      </div>
    </div>

    <!-- MAIN CLINICAL TABS -->
    <div class="crm-card">
      <ul class="nav nav-tabs mb-4" id="doctorNavTabs" role="tablist">
        <li class="nav-item">
          <button class="nav-link active" id="tab-appts-btn" data-bs-toggle="tab" data-bs-target="#tab-appts">
            <i class="bi bi-calendar-check-fill me-1"></i> Appointment Center
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-patients-btn" data-bs-toggle="tab" data-bs-target="#tab-patients">
            <i class="bi bi-person-lines-fill me-1"></i> My Patients & Medical History
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-rx-btn" data-bs-toggle="tab" data-bs-target="#tab-rx">
            <i class="bi bi-prescription2 me-1"></i> Prescriptions & Records
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-profile-btn" data-bs-toggle="tab" data-bs-target="#tab-profile">
            <i class="bi bi-person-gear me-1"></i> Profile & Clinic Schedule
          </button>
        </li>
      </ul>

      <div class="tab-content" id="doctorTabContent">

        <!-- ==========================================
             TAB 1: APPOINTMENT CENTER
             ========================================== -->
        <div class="tab-pane fade show active" id="tab-appts">
          <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
            <div class="btn-group" role="group">
              <button class="btn btn-sm btn-outline-primary active" onclick="loadDoctorAppointments('today', this)">Today's Queue</button>
              <button class="btn btn-sm btn-outline-primary" onclick="loadDoctorAppointments('upcoming', this)">Upcoming</button>
              <button class="btn btn-sm btn-outline-primary" onclick="loadDoctorAppointments('completed', this)">Completed</button>
              <button class="btn btn-sm btn-outline-primary" onclick="loadDoctorAppointments('cancelled', this)">Cancelled</button>
              <button class="btn btn-sm btn-outline-primary" onclick="loadDoctorAppointments('all', this)">All</button>
            </div>
          </div>

          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>Patient</th>
                  <th>Age / Blood</th>
                  <th>Date & Time</th>
                  <th>Consultation Reason</th>
                  <th>Payment</th>
                  <th>Status</th>
                  <th class="text-end">Doctor Actions</th>
                </tr>
              </thead>
              <tbody id="doctorApptsTableBody">
                <!-- Populated dynamically via API -->
              </tbody>
            </table>
          </div>
        </div>

        <!-- ==========================================
             TAB 2: MY PATIENTS & MEDICAL HISTORY
             ========================================== -->
        <div class="tab-pane fade" id="tab-patients">
          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>Patient ID</th>
                  <th>Patient Name</th>
                  <th>Age</th>
                  <th>Blood Group</th>
                  <th>Last Consultation</th>
                  <th>Previous Problem</th>
                  <th class="text-end">Medical History</th>
                </tr>
              </thead>
              <tbody id="doctorPatientsTableBody">
                <!-- Populated dynamically via API -->
              </tbody>
            </table>
          </div>
        </div>

        <!-- ==========================================
             TAB 3: PRESCRIPTION & MEDICAL RECORD BUILDER
             ========================================== -->
        <div class="tab-pane fade" id="tab-rx">
          <div class="row g-4">
            <div class="col-lg-12">
              <h4 class="fw-bold mb-3"><i class="bi bi-file-earmark-medical text-primary"></i> Create Clinical Consultation Record & Prescription</h4>
              
              <div class="row g-3 mb-3">
                <div class="col-md-3">
                  <label class="form-label fw-bold">Appointment / Patient</label>
                  <select id="rx-appointment-select" class="form-select" onchange="onRxAppointmentSelected()">
                    <!-- Populated dynamically -->
                  </select>
                </div>
                <div class="col-md-3">
                  <label class="form-label fw-bold">Diagnosis</label>
                  <input type="text" id="rx-diagnosis" class="form-control" placeholder="e.g. Viral Fever, Hypertension"/>
                </div>
                <div class="col-md-3">
                  <label class="form-label fw-bold">Symptoms</label>
                  <input type="text" id="rx-symptoms" class="form-control" placeholder="e.g. Fever, Headache, Body Pain"/>
                </div>
                <div class="col-md-3">
                  <label class="form-label fw-bold">Follow-up Timeline</label>
                  <input type="text" id="rx-followup" class="form-control" placeholder="e.g. After 5 days"/>
                </div>
              </div>

              <!-- Medicine Items Table -->
              <div class="card mb-3 border-0 bg-light p-3">
                <div class="d-flex justify-content-between align-items-center mb-2">
                  <h6 class="fw-bold mb-0"><i class="bi bi-capsule text-primary"></i> Prescribed Medicines</h6>
                  <button type="button" class="btn btn-sm btn-primary" onclick="addMedicineRow()">
                    <i class="bi bi-plus-circle me-1"></i> Add Medicine
                  </button>
                </div>

                <div class="table-responsive">
                  <table class="table table-bordered bg-white" id="medicinesTable">
                    <thead class="table-light">
                      <tr>
                        <th>Medicine Name</th>
                        <th>Dosage</th>
                        <th>Frequency</th>
                        <th>Duration</th>
                        <th>Instructions</th>
                        <th style="width: 40px;"></th>
                      </tr>
                    </thead>
                    <tbody id="medicineTableRows">
                      <tr>
                        <td><input type="text" class="form-control form-control-sm m-name" value="Paracetamol 500mg"/></td>
                        <td><input type="text" class="form-control form-control-sm m-dosage" value="500mg"/></td>
                        <td><input type="text" class="form-control form-control-sm m-freq" value="1-0-1"/></td>
                        <td><input type="text" class="form-control form-control-sm m-duration" value="5 days"/></td>
                        <td><input type="text" class="form-control form-control-sm m-instructions" value="After food"/></td>
                        <td class="text-center"><button class="btn btn-sm btn-outline-danger" onclick="removeMedicineRow(this)"><i class="bi bi-x"></i></button></td>
                      </tr>
                    </tbody>
                  </table>
                </div>
              </div>

              <div class="row g-3 mb-3">
                <div class="col-md-6">
                  <label class="form-label fw-bold">Clinical Notes / Advice</label>
                  <textarea id="rx-notes" class="form-control" rows="3" placeholder="Drink warm water, take rest, avoid cold beverages..."></textarea>
                </div>
                <div class="col-md-6">
                  <label class="form-label fw-bold">Diagnostic Lab Tests (Optional)</label>
                  <textarea id="rx-labtests" class="form-control" rows="3" placeholder="CBC (Complete Blood Count), Blood Sugar, Lipid Profile..."></textarea>
                </div>
              </div>

              <button class="btn btn-success px-4 py-2" onclick="savePrescriptionAndRecord()">
                <i class="bi bi-check2-circle me-1"></i> Issue Prescription & Complete Visit
              </button>
            </div>
          </div>
        </div>

        <!-- ==========================================
             TAB 4: DOCTOR PROFILE & CLINIC SCHEDULE
             ========================================== -->
        <div class="tab-pane fade" id="tab-profile">
          <form id="doctorProfileForm" onsubmit="saveDoctorProfile(event)">
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label fw-bold">Full Name</label>
                <input type="text" id="prof-name" class="form-control" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Specialization</label>
                <input type="text" id="prof-specialization" class="form-control" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Qualifications</label>
                <input type="text" id="prof-qualification" class="form-control" placeholder="MBBS, MD" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Experience (Years)</label>
                <input type="number" id="prof-experience" class="form-control" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Consultation Fee (₹)</label>
                <input type="number" id="prof-fee" class="form-control" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Hospital Affiliation</label>
                <input type="text" id="prof-hospital" class="form-control" required/>
              </div>
              <div class="col-md-12">
                <label class="form-label fw-bold">Clinic Address</label>
                <input type="text" id="prof-clinicAddress" class="form-control" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Available Days</label>
                <input type="text" id="prof-availableDays" class="form-control" placeholder="Monday, Wednesday, Friday" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Available Hours</label>
                <input type="text" id="prof-availableTime" class="form-control" placeholder="10:00 AM - 02:00 PM" required/>
              </div>
              <div class="col-md-12">
                <label class="form-label fw-bold">About Doctor</label>
                <textarea id="prof-about" class="form-control" rows="3"></textarea>
              </div>
            </div>
            <button type="submit" class="btn btn-primary mt-3 px-4 py-2">
              <i class="bi bi-save me-1"></i> Save Profile & Timings
            </button>
          </form>
        </div>

      </div>
    </div>

  </main>

  <!-- ==========================================
       MODALS
       ========================================== -->

  <!-- PATIENT PREVIOUS MEDICAL HISTORY MODAL -->
  <div class="modal fade" id="historyModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="historyModalTitle">Patient Medical Records Timeline</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body">
          <div class="d-flex align-items-center gap-3 p-3 bg-light rounded-3 mb-4">
            <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center" style="width: 48px; height: 48px; font-size: 1.2rem;">
              <i class="bi bi-person-fill"></i>
            </div>
            <div>
              <h5 class="fw-bold mb-0" id="hist-patientName">Adarsh Mishra</h5>
              <div class="text-muted small">Age: <strong id="hist-age">26</strong> | Blood Group: <span class="badge bg-danger" id="hist-blood">B+</span></div>
            </div>
          </div>

          <h6 class="fw-bold text-secondary mb-3"><i class="bi bi-clock-history me-1"></i> Previous Clinical Visits:</h6>
          <div class="timeline" id="patientHistoryTimeline">
            <!-- Rendered dynamically -->
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- VIEW PRESCRIPTION MODAL -->
  <div class="modal fade" id="prescriptionModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <div class="modal-header bg-light">
          <h5 class="modal-title"><i class="bi bi-prescription2 text-primary"></i> Doctor's Prescription</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body p-4" id="prescriptionPrintArea">
          <!-- Rendered dynamically -->
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-outline-primary" onclick="window.print()"><i class="bi bi-printer me-1"></i> Print</button>
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- Footer -->
  <footer class="crm-footer text-center">
    <div class="container small text-muted">&copy; 2026 HealthCRM Doctor Workspace. Confidential Medical Portal.</div>
  </footer>

  <!-- Bootstrap 5 JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- ==========================================
       DOCTOR WORKSPACE JAVASCRIPT
       ========================================== -->
  <script>
    const DOCTOR_ID = 1; // Default logged-in doctor
    const API_DOC = '${pageContext.request.contextPath}/api/doctor';

    document.addEventListener('DOMContentLoaded', () => {
      loadDoctorDashboard();
    });

    function loadDoctorDashboard() {
      loadDoctorProfile();
      loadDoctorMetrics();
      loadDoctorAppointments('today');
      loadDoctorPatients();
    }

    // 1. DOCTOR PROFILE
    async function loadDoctorProfile() {
      try {
        const res = await fetch(`\${API_DOC}/\${DOCTOR_ID}/profile`);
        const json = await res.json();
        if (json.success) {
          const d = json.data;
          document.getElementById('doc-name').innerText = d.name;
          document.getElementById('doc-specialization').innerText = d.specialization;
          document.getElementById('doc-qualification').innerText = `\${d.qualification} • \${d.experienceYears} Years Experience`;
          document.getElementById('doc-hospital').innerText = d.hospital || 'Apollo Heart Center';
          document.getElementById('doc-clinicAddress').innerText = d.clinicAddress || 'Clinic Address';
          document.getElementById('doc-consultationFee').innerText = '₹' + d.consultationFee;
          document.getElementById('doc-availableDays').innerText = d.availableDays || 'Monday, Wednesday, Friday';
          document.getElementById('doc-availableTime').innerText = d.availableTime || '10:00 AM - 02:00 PM';
          if (d.profilePicture) document.getElementById('doc-profilePic').src = d.profilePicture;

          // Also prefill profile form
          document.getElementById('prof-name').value = d.name;
          document.getElementById('prof-specialization').value = d.specialization;
          document.getElementById('prof-qualification').value = d.qualification;
          document.getElementById('prof-experience').value = d.experienceYears;
          document.getElementById('prof-fee').value = d.consultationFee;
          document.getElementById('prof-hospital').value = d.hospital;
          document.getElementById('prof-clinicAddress').value = d.clinicAddress;
          document.getElementById('prof-availableDays').value = d.availableDays;
          document.getElementById('prof-availableTime').value = d.availableTime;
          document.getElementById('prof-about').value = d.about;
        }
      } catch (e) { console.error(e); }
    }

    async function saveDoctorProfile(e) {
      e.preventDefault();
      const updated = {
        name: document.getElementById('prof-name').value,
        specialization: document.getElementById('prof-specialization').value,
        qualification: document.getElementById('prof-qualification').value,
        experienceYears: parseInt(document.getElementById('prof-experience').value),
        consultationFee: parseFloat(document.getElementById('prof-fee').value),
        hospital: document.getElementById('prof-hospital').value,
        clinicAddress: document.getElementById('prof-clinicAddress').value,
        availableDays: document.getElementById('prof-availableDays').value,
        availableTime: document.getElementById('prof-availableTime').value,
        about: document.getElementById('prof-about').value
      };
      const res = await fetch(`\${API_DOC}/\${DOCTOR_ID}/profile`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(updated)
      });
      const json = await res.json();
      if (json.success) {
        alert('Doctor Profile & Clinic Availability updated!');
        loadDoctorProfile();
      }
    }

    // 2. DASHBOARD 6 METRICS
    async function loadDoctorMetrics() {
      try {
        const res = await fetch(`\${API_DOC}/\${DOCTOR_ID}/metrics`);
        const json = await res.json();
        if (json.success) {
          const m = json.data;
          document.getElementById('doc-kpi-today').innerText = m.todayAppointments;
          document.getElementById('doc-kpi-upcoming').innerText = m.upcomingAppointments;
          document.getElementById('doc-kpi-patients').innerText = m.totalPatients;
          document.getElementById('doc-kpi-completed').innerText = m.completedConsultations;
          document.getElementById('doc-kpi-pending').innerText = m.pendingConsultations;
          document.getElementById('doc-kpi-revenue').innerText = '₹' + Number(m.revenue).toLocaleString();
        }
      } catch (e) { console.error(e); }
    }

    // 3. APPOINTMENT MANAGEMENT
    async function loadDoctorAppointments(filter = 'today', btnElement = null) {
      if (btnElement) {
        btnElement.parentElement.querySelectorAll('button').forEach(b => b.classList.remove('active'));
        btnElement.classList.add('active');
      }
      try {
        const res = await fetch(`\${API_DOC}/\${DOCTOR_ID}/appointments?filter=\${filter}`);
        const json = await res.json();
        const tbody = document.getElementById('doctorApptsTableBody');
        const select = document.getElementById('rx-appointment-select');
        tbody.innerHTML = '';
        select.innerHTML = '<option value="">-- Select Patient Appointment --</option>';

        if (!json.data || json.data.length === 0) {
          tbody.innerHTML = '<tr><td colspan="7" class="text-center py-4 text-muted">No appointments under this filter</td></tr>';
          return;
        }

        json.data.forEach(a => {
          select.innerHTML += `<option value="\${a.id}" data-pid="\${a.patientId}" data-pname="\${a.patientName}" data-reason="\${a.reason}">
            #APT-\${a.id} - \${a.patientName} (\${a.appointmentTime})
          </option>`;

          let badgeStatus = 'bg-secondary';
          if (a.status === 'ACCEPTED' || a.status === 'TODAY') badgeStatus = 'bg-info text-dark';
          if (a.status === 'COMPLETED') badgeStatus = 'bg-success';
          if (a.status === 'REJECTED' || a.status === 'CANCELLED') badgeStatus = 'bg-danger';
          if (a.status === 'PENDING') badgeStatus = 'bg-warning text-dark';

          tbody.innerHTML += `
            <tr>
              <td>
                <div class="fw-bold text-dark">\${a.patientName}</div>
                <small class="text-muted">ID: #PT-\${a.patientId}</small>
              </td>
              <td>
                <div>\${a.patientAge} Yrs</div>
                <span class="badge bg-danger-subtle text-danger fw-bold">\${a.patientBloodGroup || 'B+'}</span>
              </td>
              <td>
                <div>\${a.appointmentDate}</div>
                <small class="text-muted"><i class="bi bi-clock me-1"></i>\${a.appointmentTime}</small>
              </td>
              <td>\${a.reason || 'General Health Check'}</td>
              <td>
                <span class="badge \${a.paymentStatus === 'PAID' ? 'bg-success' : 'bg-warning text-dark'}">\${a.paymentStatus}</span>
              </td>
              <td>
                <span class="badge \${badgeStatus}">\${a.status}</span>
              </td>
              <td class="text-end">
                <div class="btn-group btn-group-sm">
                  \${a.status === 'PENDING' ? `
                    <button class="btn btn-success" title="Accept" onclick="appointmentAction(\${a.id}, 'accept')"><i class="bi bi-check-lg"></i> Accept</button>
                    <button class="btn btn-danger" title="Reject" onclick="appointmentAction(\${a.id}, 'reject')"><i class="bi bi-x-lg"></i></button>
                  ` : ''}
                  \${a.status === 'ACCEPTED' || a.status === 'TODAY' ? `
                    <button class="btn btn-primary" title="Complete" onclick="appointmentAction(\${a.id}, 'complete')"><i class="bi bi-check2-all"></i> Complete</button>
                    <button class="btn btn-outline-danger" title="Cancel" onclick="appointmentAction(\${a.id}, 'cancel')"><i class="bi bi-x-circle"></i></button>
                  ` : ''}
                  <button class="btn btn-warning text-dark fw-semibold" title="Write Prescription" onclick="openRxForAppointment(\${a.id}, \${a.patientId}, '\${a.patientName}', '\${a.reason}')">
                    <i class="bi bi-pencil-square"></i> Write Rx
                  </button>
                  <button class="btn btn-outline-info" title="Patient History" onclick="viewPatientTimeline(\${a.patientId}, '\${a.patientName}', \${a.patientAge}, '\${a.patientBloodGroup}')">
                    <i class="bi bi-clock-history"></i> History
                  </button>
                  <button class="btn btn-outline-success" title="View Prescription" onclick="viewPrescription(\${a.id})">
                    <i class="bi bi-receipt"></i> View Rx
                  </button>
                </div>
              </td>
            </tr>
          `;
        });
      } catch (e) { console.error(e); }
    }

    async function appointmentAction(id, action) {
      // Calls PATCH /api/doctor/appointments/{id}/action?action={action}
      await fetch(`\${API_DOC}/appointments/\${id}/action?action=\${action}`, { method: 'PATCH' });
      loadDoctorAppointments();
      loadDoctorMetrics();
    }

    function openRxForAppointment(apptId, patientId, patientName, reason) {
      document.getElementById('tab-rx-btn').click();
      const select = document.getElementById('rx-appointment-select');
      select.value = apptId;
      if (!select.value) {
        select.innerHTML += `<option value="\${apptId}" data-pid="\${patientId}" data-pname="\${patientName}" data-reason="\${reason}" selected>#APT-\${apptId} - \${patientName}</option>`;
      }
      document.getElementById('rx-diagnosis').value = reason || 'General Health Consultation';
      document.getElementById('rx-diagnosis').focus();
    }

    // 4. PATIENT MANAGEMENT & HISTORY TIMELINE
    async function loadDoctorPatients() {
      try {
        const res = await fetch(`\${API_DOC}/\${DOCTOR_ID}/patients`);
        const json = await res.json();
        const tbody = document.getElementById('doctorPatientsTableBody');
        tbody.innerHTML = '';
        if (!json.data || json.data.length === 0) {
          tbody.innerHTML = '<tr><td colspan="7" class="text-center py-3 text-muted">No assigned patients found</td></tr>';
          return;
        }
        json.data.forEach(p => {
          tbody.innerHTML += `
            <tr>
              <td><strong>#PT-\${p.patientId}</strong></td>
              <td class="fw-bold">\${p.patientName}</td>
              <td>\${p.patientAge || 26} Yrs</td>
              <td><span class="badge bg-danger">\${p.patientBloodGroup || 'B+'}</span></td>
              <td>\${p.lastVisitDate}</td>
              <td>\${p.lastReason || 'Routine Checkup'}</td>
              <td class="text-end">
                <button class="btn btn-sm btn-outline-primary" onclick="viewPatientTimeline(\${p.patientId}, '\${p.patientName}', \${p.patientAge}, '\${p.patientBloodGroup}')">
                  <i class="bi bi-journal-medical me-1"></i> View Past Visits
                </button>
              </td>
            </tr>
          `;
        });
      } catch (e) { console.error(e); }
    }

    async function viewPatientTimeline(patientId, name, age, blood) {
      document.getElementById('hist-patientName').innerText = name;
      document.getElementById('hist-age').innerText = age || '26';
      document.getElementById('hist-blood').innerText = blood || 'B+';

      const res = await fetch(`\${API_DOC}/patients/\${patientId}/history`);
      const json = await res.json();
      const timeline = document.getElementById('patientHistoryTimeline');
      timeline.innerHTML = '';

      if (!json.data || json.data.length === 0) {
        timeline.innerHTML = '<p class="text-muted">No prior recorded visits for this patient.</p>';
      } else {
        json.data.forEach(h => {
          timeline.innerHTML += `
            <div class="timeline-item">
              <div class="fw-bold text-primary">\${h.visitDate}</div>
              <div class="fw-bold text-dark fs-6 mt-1">\${h.diagnosis}</div>
              <div class="small text-muted mb-1">Symptoms: \${h.symptoms || 'N/A'}</div>
              <div class="small bg-white p-2 border rounded">\${h.medicalNotes || 'Consultation completed'}</div>
            </div>
          `;
        });
      }
      new bootstrap.Modal(document.getElementById('historyModal')).show();
    }

    // 5. PRESCRIPTION & MEDICAL RECORD CREATION
    function onRxAppointmentSelected() {
      const select = document.getElementById('rx-appointment-select');
      const opt = select.options[select.selectedIndex];
      if (opt && opt.dataset.reason) {
        document.getElementById('rx-diagnosis').value = opt.dataset.reason;
      }
    }

    function addMedicineRow() {
      const tbody = document.getElementById('medicineTableRows');
      const tr = document.createElement('tr');
      tr.innerHTML = `
        <td><input type="text" class="form-control form-control-sm m-name" placeholder="e.g. Amoxicillin 500mg"/></td>
        <td><input type="text" class="form-control form-control-sm m-dosage" placeholder="500mg"/></td>
        <td><input type="text" class="form-control form-control-sm m-freq" placeholder="1-0-1"/></td>
        <td><input type="text" class="form-control form-control-sm m-duration" placeholder="5 days"/></td>
        <td><input type="text" class="form-control form-control-sm m-instructions" placeholder="After food"/></td>
        <td class="text-center"><button class="btn btn-sm btn-outline-danger" onclick="removeMedicineRow(this)"><i class="bi bi-x"></i></button></td>
      `;
      tbody.appendChild(tr);
    }

    function removeMedicineRow(btn) {
      btn.closest('tr').remove();
    }

    async function savePrescriptionAndRecord() {
      const select = document.getElementById('rx-appointment-select');
      const apptId = parseInt(select.value);
      if (!apptId) {
        alert('Please select an active patient appointment first');
        return;
      }
      const opt = select.options[select.selectedIndex];

      const medicines = [];
      document.querySelectorAll('#medicineTableRows tr').forEach(row => {
        const name = row.querySelector('.m-name').value;
        if (name) {
          medicines.push({
            medicineName: name,
            dosage: row.querySelector('.m-dosage').value,
            frequency: row.querySelector('.m-freq').value,
            duration: row.querySelector('.m-duration').value,
            instructions: row.querySelector('.m-instructions').value
          });
        }
      });

      const payload = {
        prescription: {
          appointmentId: apptId,
          doctorId: DOCTOR_ID,
          doctorName: document.getElementById('doc-name').innerText,
          patientId: parseInt(opt.dataset.pid),
          patientName: opt.dataset.pname,
          diagnosis: document.getElementById('rx-diagnosis').value,
          instructions: document.getElementById('rx-notes').value
        },
        medicines: medicines
      };

      const res = await fetch(`\${API_DOC}/prescriptions`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
      });
      const json = await res.json();
      if (json.success) {
        alert('Prescription and Medical Record created successfully!');
        loadDoctorAppointments('today');
        loadDoctorMetrics();
        // Switch back to appointments tab
        document.getElementById('tab-appts-btn').click();
      } else {
        alert(json.message || 'Error creating prescription');
      }
    }

    async function viewPrescription(appointmentId) {
      const res = await fetch(`\${API_DOC}/prescriptions/appointment/\${appointmentId}`);
      const json = await res.json();
      const area = document.getElementById('prescriptionPrintArea');
      if (json.success) {
        const p = json.data;
        let medRows = '';
        (p.medicines || []).forEach(m => {
          medRows += `
            <tr>
              <td><strong>\${m.medicineName}</strong></td>
              <td>\${m.dosage}</td>
              <td><span class="badge bg-primary">\${m.frequency}</span></td>
              <td>\${m.duration}</td>
              <td>\${m.instructions}</td>
            </tr>
          `;
        });
        area.innerHTML = `
          <div class="border p-4 bg-white rounded">
            <div class="d-flex justify-content-between border-bottom pb-3 mb-3">
              <div>
                <h4 class="fw-bold mb-0 text-primary">\${p.doctorName}</h4>
                <div class="text-muted small">Cardiologist • Apollo Heart Center</div>
              </div>
              <div class="text-end">
                <h5 class="fw-bold mb-0 text-danger">Rx Prescription</h5>
                <div class="text-muted small">Date: \${p.createdAt ? p.createdAt.substring(0,10) : 'Today'}</div>
              </div>
            </div>

            <div class="row mb-3 small">
              <div class="col-6"><strong>Patient Name:</strong> \${p.patientName} (ID: #PT-\${p.patientId})</div>
              <div class="col-6 text-end"><strong>Diagnosis:</strong> \${p.diagnosis}</div>
            </div>

            <table class="table table-bordered table-sm mb-3">
              <thead class="table-light">
                <tr>
                  <th>Medicine</th>
                  <th>Dosage</th>
                  <th>Frequency</th>
                  <th>Duration</th>
                  <th>Instructions</th>
                </tr>
              </thead>
              <tbody>\${medRows}</tbody>
            </table>

            <div class="small"><strong>Doctor's Advice / Notes:</strong> \${p.instructions || 'Take rest and drink plenty of fluids.'}</div>
          </div>
        `;
        new bootstrap.Modal(document.getElementById('prescriptionModal')).show();
      } else {
        alert('No prescription has been generated for this appointment yet.');
      }
    }
  </script>
</body>
</html>
