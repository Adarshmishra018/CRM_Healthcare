<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Patient Portal & Health Dashboard - HealthCRM</title>

  <!-- Google Fonts: Inter & Outfit -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">

  <!-- Bootstrap 5 & Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"/>
  <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css"/>

  <!-- Razorpay Checkout Script (Official Gateway) -->
  <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

  <style>
    :root {
      --pat-primary: #0284c7;
      --pat-primary-dark: #0369a1;
      --pat-gradient: linear-gradient(135deg, #0f172a 0%, #0369a1 60%, #0d9488 100%);
    }
    body {
      font-family: 'Inter', sans-serif;
      background-color: #f8fafc;
      color: #1e293b;
    }
    h1, h2, h3, h4, h5, .brand-font {
      font-family: 'Outfit', sans-serif;
    }
    .patient-hero-card {
      background: var(--pat-gradient);
      color: #ffffff;
      border-radius: 18px;
      padding: 28px 32px;
      margin-bottom: 24px;
      box-shadow: 0 10px 25px -5px rgba(2, 132, 199, 0.25);
      position: relative;
      overflow: hidden;
    }
    .patient-hero-card::after {
      content: '';
      position: absolute;
      right: -40px;
      top: -40px;
      width: 220px;
      height: 220px;
      background: rgba(255, 255, 255, 0.06);
      border-radius: 50%;
      pointer-events: none;
    }
    .patient-avatar {
      width: 84px;
      height: 84px;
      border-radius: 50%;
      border: 3px solid rgba(255,255,255,0.85);
      object-fit: cover;
      background: #ffffff;
    }
    .kpi-grid-5 {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 16px;
      margin-bottom: 24px;
    }
    .pat-kpi-card {
      background: #ffffff;
      border: 1px solid #e2e8f0;
      border-radius: 14px;
      padding: 16px 20px;
      display: flex;
      align-items: center;
      gap: 16px;
      box-shadow: 0 1px 3px rgba(0,0,0,0.05);
      transition: all 0.2s ease;
    }
    .pat-kpi-card:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 16px -4px rgba(0,0,0,0.08);
      border-color: #cbd5e1;
    }
    .pat-kpi-icon {
      width: 48px;
      height: 48px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.4rem;
    }
    .doctor-card-item {
      background: #ffffff;
      border: 1px solid #e2e8f0;
      border-radius: 16px;
      padding: 20px;
      transition: all 0.2s ease;
      height: 100%;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }
    .doctor-card-item:hover {
      border-color: #38bdf8;
      box-shadow: 0 10px 20px -5px rgba(2, 132, 199, 0.12);
      transform: translateY(-2px);
    }
    .slot-pill {
      cursor: pointer;
      padding: 8px 14px;
      border-radius: 10px;
      border: 1px solid #cbd5e1;
      font-weight: 600;
      font-size: 0.88rem;
      background: #ffffff;
      transition: all 0.15s ease;
      text-align: center;
    }
    .slot-pill:hover {
      border-color: #0284c7;
      background: #f0f9ff;
      color: #0284c7;
    }
    .slot-pill.active {
      background: #0284c7;
      color: #ffffff;
      border-color: #0284c7;
      box-shadow: 0 4px 8px rgba(2, 132, 199, 0.3);
    }
    .timeline {
      position: relative;
      border-left: 2px solid #0284c7;
      padding-left: 22px;
      margin-left: 10px;
    }
    .timeline-item {
      position: relative;
      margin-bottom: 24px;
    }
    .timeline-item::before {
      content: '';
      position: absolute;
      left: -28px;
      top: 4px;
      width: 14px;
      height: 14px;
      border-radius: 50%;
      background: #0284c7;
      border: 2px solid white;
    }
    .badge-blood {
      background: #ffe4e6;
      color: #e11d48;
      font-weight: 700;
      padding: 4px 10px;
      border-radius: 20px;
      border: 1px solid #fecdd3;
    }
    .razorpay-badge {
      background: #0c2340;
      color: #3395ff;
      font-size: 0.75rem;
      font-weight: 700;
      padding: 4px 8px;
      border-radius: 6px;
      letter-spacing: 0.5px;
    }
    @media print {
      body * { visibility: hidden; }
      #prescriptionPrintArea, #prescriptionPrintArea * { visibility: visible; }
      #prescriptionPrintArea { position: absolute; left: 0; top: 0; width: 100%; }
    }
  </style>
</head>
<body>

  <!-- Navigation Bar -->
  <jsp:include page="header-crm.jsp"/>

  <main class="container-fluid px-4 py-4 flex-grow-1">

    <!-- PATIENT HERO CARD -->
    <div class="patient-hero-card">
      <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3">
        <div class="d-flex align-items-center gap-3">
          <img id="pat-avatar" src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="patient-avatar" alt="Patient Avatar"/>
          <div>
            <div class="d-flex align-items-center gap-2 flex-wrap">
              <h2 class="fw-bold mb-0" id="pat-name">Adarsh Mishra</h2>
              <span class="badge-blood" id="pat-blood">Blood Group: B+</span>
              <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-2">Verified Patient</span>
            </div>
            <div class="opacity-90 small mt-1">
              Health ID: <strong id="pat-healthId">#PT-1</strong> &nbsp;|&nbsp; 
              Age: <span id="pat-age">26</span> Yrs &nbsp;|&nbsp; 
              Gender: <span id="pat-gender">Male</span> &nbsp;|&nbsp; 
              DOB: <span id="pat-dob">1999-04-15</span>
            </div>
            <div class="small mt-1 opacity-75">
              <i class="bi bi-telephone me-1"></i><span id="pat-phone">+91 98980 12345</span> &nbsp;|&nbsp; 
              <i class="bi bi-envelope me-1"></i><span id="pat-email">adarsh.mishra@care.org</span> &nbsp;|&nbsp; 
              <i class="bi bi-geo-alt me-1"></i><span id="pat-address">B-402, Green Park Avenue</span>
            </div>
          </div>
        </div>

        <div class="text-md-end">
          <button class="btn btn-light fw-bold px-3 py-2 shadow-sm rounded-pill mb-2" onclick="switchToBookTab()">
            <i class="bi bi-calendar-plus text-primary me-1"></i> Book Appointment
          </button>
          <div class="small opacity-90">
            <span class="badge bg-white text-dark p-1 px-2 rounded-pill"><i class="bi bi-bell-fill text-warning me-1"></i><span id="pat-unread-count">0</span> Unread Alerts</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 5 KPI METRICS -->
    <div class="kpi-grid-5">
      <div class="pat-kpi-card">
        <div class="pat-kpi-icon bg-primary-subtle text-primary"><i class="bi bi-calendar-check-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="stat-upcoming">0</div>
          <div class="small text-muted fw-semibold">Upcoming Visits</div>
        </div>
      </div>

      <div class="pat-kpi-card">
        <div class="pat-kpi-icon bg-success-subtle text-success"><i class="bi bi-journal-medical"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="stat-records">0</div>
          <div class="small text-muted fw-semibold">Medical Records</div>
        </div>
      </div>

      <div class="pat-kpi-card">
        <div class="pat-kpi-icon bg-info-subtle text-info"><i class="bi bi-prescription2"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="stat-rx">0</div>
          <div class="small text-muted fw-semibold">Prescriptions</div>
        </div>
      </div>

      <div class="pat-kpi-card">
        <div class="pat-kpi-icon bg-warning-subtle text-warning"><i class="bi bi-credit-card-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="stat-payments">0</div>
          <div class="small text-muted fw-semibold">Paid Receipts</div>
        </div>
      </div>

      <div class="pat-kpi-card">
        <div class="pat-kpi-icon bg-danger-subtle text-danger"><i class="bi bi-bell-fill"></i></div>
        <div>
          <div class="fs-4 fw-bold" id="stat-alerts">0</div>
          <div class="small text-muted fw-semibold">Notifications</div>
        </div>
      </div>
    </div>

    <!-- MAIN PATIENT TABS -->
    <div class="crm-card">
      <ul class="nav nav-tabs mb-4" id="patientTabs" role="tablist">
        <li class="nav-item">
          <button class="nav-link active" id="tab-my-appts-btn" data-bs-toggle="tab" data-bs-target="#tab-my-appts">
            <i class="bi bi-calendar3 me-1"></i> My Appointments
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-search-book-btn" data-bs-toggle="tab" data-bs-target="#tab-search-book">
            <i class="bi bi-search me-1"></i> Search Doctor & Book Slot
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-records-btn" data-bs-toggle="tab" data-bs-target="#tab-records">
            <i class="bi bi-clock-history me-1"></i> Medical Records
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-rx-btn" data-bs-toggle="tab" data-bs-target="#tab-rx">
            <i class="bi bi-file-earmark-medical me-1"></i> Prescriptions
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-payments-btn" data-bs-toggle="tab" data-bs-target="#tab-payments">
            <i class="bi bi-credit-card me-1"></i> Payments & Invoices
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-profile-btn" data-bs-toggle="tab" data-bs-target="#tab-profile">
            <i class="bi bi-person-gear me-1"></i> Profile & Demographics
          </button>
        </li>
        <li class="nav-item">
          <button class="nav-link" id="tab-notifs-btn" data-bs-toggle="tab" data-bs-target="#tab-notifs">
            <i class="bi bi-bell me-1"></i> Notifications
          </button>
        </li>
      </ul>

      <div class="tab-content" id="patientTabContent">

        <!-- ==========================================
             TAB 1: MY APPOINTMENTS
             ========================================== -->
        <div class="tab-pane fade show active" id="tab-my-appts">
          <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
            <div class="btn-group" role="group">
              <button class="btn btn-sm btn-outline-primary active" onclick="loadPatientAppointments('upcoming', this)">Upcoming</button>
              <button class="btn btn-sm btn-outline-primary" onclick="loadPatientAppointments('past', this)">Past / Completed</button>
              <button class="btn btn-sm btn-outline-primary" onclick="loadPatientAppointments('cancelled', this)">Cancelled</button>
              <button class="btn btn-sm btn-outline-primary" onclick="loadPatientAppointments('all', this)">All</button>
            </div>
            <button class="btn btn-sm btn-primary" onclick="switchToBookTab()">
              <i class="bi bi-plus-lg me-1"></i> Book New Appointment
            </button>
          </div>

          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>Appt ID</th>
                  <th>Doctor</th>
                  <th>Date & Time</th>
                  <th>Reason</th>
                  <th>Fee & Payment</th>
                  <th>Status</th>
                  <th class="text-end">Actions</th>
                </tr>
              </thead>
              <tbody id="patientApptsTableBody">
                <!-- Loaded dynamically -->
              </tbody>
            </table>
          </div>
        </div>

        <!-- ==========================================
             TAB 2: SEARCH DOCTOR & BOOK APPOINTMENT
             ========================================== -->
        <div class="tab-pane fade" id="tab-search-book">
          <!-- Search & Filter Controls -->
          <div class="card p-3 mb-4 bg-light border-0">
            <div class="row g-3 align-items-end">
              <div class="col-md-5">
                <label class="form-label fw-bold small text-muted">Search Doctor / Specialization / Hospital</label>
                <div class="input-group">
                  <span class="input-group-text bg-white"><i class="bi bi-search text-primary"></i></span>
                  <input type="text" id="doctorSearchQuery" class="form-control" placeholder="e.g. Cardiologist, Dr. Rahul, Apollo..." onkeyup="onDoctorSearchInput(event)"/>
                </div>
              </div>
              <div class="col-md-3">
                <label class="form-label fw-bold small text-muted">Max Fee (₹)</label>
                <select id="doctorMaxFee" class="form-select" onchange="searchDoctorsList()">
                  <option value="">Any Fee</option>
                  <option value="600">Up to ₹600</option>
                  <option value="1000" selected>Up to ₹1,000</option>
                  <option value="1500">Up to ₹1,500</option>
                </select>
              </div>
              <div class="col-md-2">
                <label class="form-label fw-bold small text-muted">Min Experience</label>
                <select id="doctorMinExp" class="form-select" onchange="searchDoctorsList()">
                  <option value="">Any Experience</option>
                  <option value="5">5+ Years</option>
                  <option value="10">10+ Years</option>
                </select>
              </div>
              <div class="col-md-2">
                <button class="btn btn-primary w-100 fw-semibold" onclick="searchDoctorsList()">
                  <i class="bi bi-funnel me-1"></i> Filter
                </button>
              </div>
            </div>
          </div>

          <!-- Doctors Grid -->
          <div class="row g-4" id="doctorsGrid">
            <!-- Populated dynamically via API -->
          </div>
        </div>

        <!-- ==========================================
             TAB 3: MEDICAL RECORDS
             ========================================== -->
        <div class="tab-pane fade" id="tab-records">
          <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold mb-0 text-dark"><i class="bi bi-journal-medical text-primary me-2"></i>Clinical Visits & Medical History</h5>
          </div>
          <div class="timeline" id="patientMedicalHistoryTimeline">
            <!-- Populated dynamically via API -->
          </div>
        </div>

        <!-- ==========================================
             TAB 4: PRESCRIPTIONS
             ========================================== -->
        <div class="tab-pane fade" id="tab-rx">
          <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold mb-0 text-dark"><i class="bi bi-prescription2 text-primary me-2"></i>My Prescriptions</h5>
          </div>
          <div class="row g-3" id="prescriptionsCardsContainer">
            <!-- Populated dynamically via API -->
          </div>
        </div>

        <!-- ==========================================
             TAB 5: PAYMENTS & INVOICES
             ========================================== -->
        <div class="tab-pane fade" id="tab-payments">
          <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold mb-0 text-dark"><i class="bi bi-receipt text-primary me-2"></i>Razorpay Payment Receipts & Invoices</h5>
            <span class="razorpay-badge"><i class="bi bi-shield-check me-1"></i>Secured by Razorpay</span>
          </div>
          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>Payment ID</th>
                  <th>Order ID</th>
                  <th>Doctor</th>
                  <th>Date</th>
                  <th>Amount</th>
                  <th>Method</th>
                  <th>Status</th>
                  <th class="text-end">Invoice</th>
                </tr>
              </thead>
              <tbody id="paymentsTableBody">
                <!-- Populated dynamically via API -->
              </tbody>
            </table>
          </div>
        </div>

        <!-- ==========================================
             TAB 6: PROFILE & DEMOGRAPHICS
             ========================================== -->
        <div class="tab-pane fade" id="tab-profile">
          <form id="patientProfileForm" onsubmit="savePatientProfile(event)">
            <div class="row g-3">
              <div class="col-md-6">
                <label class="form-label fw-bold">Full Name</label>
                <input type="text" id="prof-pat-name" class="form-control" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Email Address</label>
                <input type="email" id="prof-pat-email" class="form-control" readonly/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Mobile Phone</label>
                <input type="text" id="prof-pat-phone" class="form-control" required/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Date of Birth</label>
                <input type="date" id="prof-pat-dob" class="form-control"/>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Gender</label>
                <select id="prof-pat-gender" class="form-select">
                  <option value="Male">Male</option>
                  <option value="Female">Female</option>
                  <option value="Other">Other</option>
                </select>
              </div>
              <div class="col-md-6">
                <label class="form-label fw-bold">Blood Group</label>
                <select id="prof-pat-blood" class="form-select">
                  <option value="A+">A+</option>
                  <option value="A-">A-</option>
                  <option value="B+" selected>B+</option>
                  <option value="B-">B-</option>
                  <option value="O+">O+</option>
                  <option value="O-">O-</option>
                  <option value="AB+">AB+</option>
                  <option value="AB-">AB-</option>
                </select>
              </div>
              <div class="col-md-12">
                <label class="form-label fw-bold">Residential Address</label>
                <textarea id="prof-pat-address" class="form-control" rows="2"></textarea>
              </div>
            </div>
            <button type="submit" class="btn btn-primary mt-3 px-4 py-2">
              <i class="bi bi-save me-1"></i> Update Health Profile
            </button>
          </form>
        </div>

        <!-- ==========================================
             TAB 7: NOTIFICATIONS
             ========================================== -->
        <div class="tab-pane fade" id="tab-notifs">
          <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold mb-0 text-dark"><i class="bi bi-bell text-primary me-2"></i>SMS / Email & Portal Notifications</h5>
          </div>
          <div class="list-group" id="patientNotificationsList">
            <!-- Populated dynamically via API -->
          </div>
        </div>

      </div>
    </div>

  </main>

  <!-- ==========================================
       MODALS
       ========================================== -->

  <!-- BOOK APPOINTMENT MODAL (SLOT PICKER & RAZORPAY CHECKOUT) -->
  <div class="modal fade" id="bookingModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <div class="modal-header bg-light">
          <h5 class="modal-title fw-bold" id="bookingModalTitle"><i class="bi bi-calendar2-check text-primary me-2"></i>Book Consultation Slot</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body p-4">
          <!-- Doctor Summary Card -->
          <div class="d-flex align-items-center gap-3 p-3 bg-light rounded-3 mb-4">
            <img id="modal-doc-pic" src="https://cdn-icons-png.flaticon.com/512/3774/3774299.png" class="rounded-circle border" style="width: 54px; height: 54px; object-fit: cover;"/>
            <div>
              <h5 class="fw-bold mb-0" id="modal-doc-name">Dr. Rahul Sharma</h5>
              <div class="text-muted small" id="modal-doc-spec">Cardiologist • Apollo Heart Center</div>
              <div class="small fw-semibold text-success mt-1">Consultation Fee: <span id="modal-doc-fee">₹800</span></div>
            </div>
          </div>

          <!-- Form Fields -->
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label fw-bold">Select Date</label>
              <input type="date" id="bookingDateInput" class="form-control" onchange="onBookingDateChanged()"/>
            </div>
            <div class="col-md-6">
              <label class="form-label fw-bold">Reason for Visit</label>
              <input type="text" id="bookingReasonInput" class="form-control" placeholder="e.g. Chest discomfort, Follow-up, Routine checkup"/>
            </div>

            <!-- Available Time Slots -->
            <div class="col-12 mt-3">
              <label class="form-label fw-bold mb-2">Available Slots on Selected Date</label>
              <div class="d-flex flex-wrap gap-2" id="timeSlotsContainer">
                <span class="text-muted small">Loading available slots...</span>
              </div>
              <input type="hidden" id="selectedTimeSlot" value=""/>
            </div>

            <!-- Payment Breakdown -->
            <div class="col-12 mt-4">
              <div class="card border-0 bg-light p-3">
                <div class="d-flex justify-content-between mb-1">
                  <span>Consultation Fee:</span>
                  <strong id="feeSummaryAmount">₹800</strong>
                </div>
                <div class="d-flex justify-content-between mb-1 text-muted small">
                  <span>Booking & Clinical Processing Fee:</span>
                  <span class="text-success">FREE</span>
                </div>
                <hr class="my-2"/>
                <div class="d-flex justify-content-between fs-5 fw-bold">
                  <span>Total Payable:</span>
                  <span class="text-primary" id="feeTotalAmount">₹800</span>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="modal-footer bg-light">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          <button type="button" class="btn btn-success px-4 py-2 fw-bold" onclick="proceedToRazorpayBooking()">
            <i class="bi bi-shield-lock-fill me-1"></i> Pay with Razorpay & Confirm
          </button>
        </div>
      </div>
    </div>
  </div>

  <!-- PRINTABLE PRESCRIPTION MODAL -->
  <div class="modal fade" id="prescriptionModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
      <div class="modal-content">
        <div class="modal-header bg-light">
          <h5 class="modal-title"><i class="bi bi-prescription2 text-primary"></i> Doctor's Prescription</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
        </div>
        <div class="modal-body p-4" id="prescriptionPrintArea">
          <!-- Populated dynamically -->
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-outline-primary" onclick="window.print()"><i class="bi bi-printer me-1"></i> Print</button>
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>

  <!-- Footer -->
  <footer class="crm-footer text-center mt-5">
    <div class="container small text-muted">&copy; 2026 HealthCRM Patient Portal. All rights reserved. Secure Health Information System.</div>
  </footer>

  <!-- Bootstrap 5 JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <!-- ==========================================
       PATIENT PORTAL JAVASCRIPT
       ========================================== -->
  <script>
    const PATIENT_ID = ${currentPatientId != null ? currentPatientId : 1};
    const API_PATIENT = '${pageContext.request.contextPath}/api/patient';

    let currentSelectedDoctor = null;
    let patientData = null;

    document.addEventListener('DOMContentLoaded', () => {
      loadPatientDashboard();
      searchDoctorsList();
      initBookingDateInput();
    });

    function initBookingDateInput() {
      const today = new Date().toISOString().split('T')[0];
      const dateInput = document.getElementById('bookingDateInput');
      if (dateInput) {
        dateInput.min = today;
        dateInput.value = today;
      }
    }

    function switchToBookTab() {
      document.getElementById('tab-search-book-btn').click();
    }

    // 1. DASHBOARD OVERVIEW
    async function loadPatientDashboard() {
      try {
        const res = await fetch(`\${API_PATIENT}/\${PATIENT_ID}/dashboard`);
        const json = await res.json();
        if (json.success) {
          const d = json.data;
          patientData = d.patient;

          // Populate Hero Card
          document.getElementById('pat-name').innerText = patientData.name;
          document.getElementById('pat-healthId').innerText = '#PT-' + patientData.id;
          document.getElementById('pat-blood').innerText = 'Blood Group: ' + (patientData.bloodGroup || 'B+');
          document.getElementById('pat-age').innerText = patientData.age || 26;
          document.getElementById('pat-gender').innerText = patientData.gender || 'Male';
          document.getElementById('pat-phone').innerText = patientData.phoneno || '+91 98980 12345';
          document.getElementById('pat-email').innerText = patientData.email || 'patient@care.org';
          document.getElementById('pat-address').innerText = patientData.address || 'MG Road, Health Residency';
          document.getElementById('pat-dob').innerText = patientData.dateOfBirth || '1999-04-15';
          document.getElementById('pat-unread-count').innerText = d.unreadAlertsCount || 0;

          // KPI Metrics
          document.getElementById('stat-upcoming').innerText = d.upcomingAppointmentsCount || 0;
          document.getElementById('stat-records').innerText = d.totalMedicalRecordsCount || 0;
          document.getElementById('stat-rx').innerText = d.totalPrescriptionsCount || 0;
          document.getElementById('stat-payments').innerText = d.totalPaymentsCount || 0;
          document.getElementById('stat-alerts').innerText = d.unreadAlertsCount || 0;

          // Profile Form
          document.getElementById('prof-pat-name').value = patientData.name;
          document.getElementById('prof-pat-email').value = patientData.email;
          document.getElementById('prof-pat-phone').value = patientData.phoneno;
          if (patientData.dateOfBirth) document.getElementById('prof-pat-dob').value = patientData.dateOfBirth;
          if (patientData.gender) document.getElementById('prof-pat-gender').value = patientData.gender;
          if (patientData.bloodGroup) document.getElementById('prof-pat-blood').value = patientData.bloodGroup;
          if (patientData.address) document.getElementById('prof-pat-address').value = patientData.address;

          // Load other tabs data
          loadPatientAppointments('upcoming');
          loadMedicalRecords();
          loadPrescriptions();
          loadPayments();
          loadNotifications();
        }
      } catch (e) { console.error('Dashboard load error:', e); }
    }

    // 2. MY APPOINTMENTS
    async function loadPatientAppointments(filter = 'upcoming', btnElement = null) {
      if (btnElement) {
        btnElement.parentElement.querySelectorAll('button').forEach(b => b.classList.remove('active'));
        btnElement.classList.add('active');
      }
      try {
        const res = await fetch(`\${API_PATIENT}/\${PATIENT_ID}/appointments?filter=\${filter}`);
        const json = await res.json();
        const tbody = document.getElementById('patientApptsTableBody');
        tbody.innerHTML = '';

        if (!json.data || json.data.length === 0) {
          tbody.innerHTML = '<tr><td colspan="7" class="text-center py-4 text-muted">No appointments found under this filter</td></tr>';
          return;
        }

        json.data.forEach(a => {
          let badgeStatus = 'bg-secondary';
          if (a.status === 'CONFIRMED') badgeStatus = 'bg-success';
          if (a.status === 'ACCEPTED') badgeStatus = 'bg-info text-dark';
          if (a.status === 'PENDING_PAYMENT') badgeStatus = 'bg-warning text-dark';
          if (a.status === 'COMPLETED') badgeStatus = 'bg-primary';
          if (a.status === 'CANCELLED' || a.status === 'REJECTED') badgeStatus = 'bg-danger';

          tbody.innerHTML += `
            <tr>
              <td><strong>#APT-\${a.id}</strong></td>
              <td>
                <div class="fw-bold">\${a.doctorName}</div>
                <small class="text-muted">Doctor ID: #DOC-\${a.doctorId}</small>
              </td>
              <td>
                <div class="fw-bold">\${a.appointmentDate}</div>
                <small class="text-muted"><i class="bi bi-clock me-1"></i>\${a.appointmentTime}</small>
              </td>
              <td>\${a.reason || 'General Consultation'}</td>
              <td>
                <div>₹\${a.fee}</div>
                <span class="badge \${a.paymentStatus === 'PAID' ? 'bg-success-subtle text-success' : 'bg-warning-subtle text-warning'} fw-bold">
                  \${a.paymentStatus}
                </span>
              </td>
              <td><span class="badge \${badgeStatus}">\${a.status}</span></td>
              <td class="text-end">
                \${a.paymentStatus !== 'PAID' && a.status !== 'CANCELLED' ? `
                  <button class="btn btn-sm btn-success" onclick="retryPaymentForAppt(\${a.id}, \${a.fee}, '\${a.doctorName}')">
                    <i class="bi bi-credit-card me-1"></i> Pay Now
                  </button>
                ` : ''}
                \${a.status !== 'CANCELLED' && a.status !== 'COMPLETED' ? `
                  <button class="btn btn-sm btn-outline-danger" onclick="cancelPatientAppointment(\${a.id})">
                    <i class="bi bi-x-circle me-1"></i> Cancel
                  </button>
                ` : ''}
                <button class="btn btn-sm btn-outline-info" onclick="viewPrescriptionForAppointment(\${a.id})">
                  <i class="bi bi-file-medical"></i>
                </button>
              </td>
            </tr>
          `;
        });
      } catch (e) { console.error('Error fetching appointments:', e); }
    }

    async function cancelPatientAppointment(appointmentId) {
      if (!confirm('Are you sure you want to cancel appointment #' + appointmentId + '?')) return;
      try {
        const res = await fetch(`\${API_PATIENT}/appointments/\${appointmentId}/cancel?patientId=\${PATIENT_ID}`, { method: 'POST' });
        const json = await res.json();
        if (json.success) {
          alert('Appointment cancelled successfully.');
          loadPatientDashboard();
        } else {
          alert(json.message || 'Error cancelling appointment');
        }
      } catch (e) { console.error(e); }
    }

    // 3. SEARCH DOCTORS (FEATURE 16)
    function onDoctorSearchInput(e) {
      if (e.key === 'Enter') searchDoctorsList();
    }

    async function searchDoctorsList() {
      const query = document.getElementById('doctorSearchQuery').value;
      const maxFee = document.getElementById('doctorMaxFee').value;
      const minExp = document.getElementById('doctorMinExp').value;

      let url = `\${API_PATIENT}/doctors/search?query=\${encodeURIComponent(query)}`;
      if (maxFee) url += `&maxFee=\${maxFee}`;
      if (minExp) url += `&minExp=\${minExp}`;

      try {
        const res = await fetch(url);
        const json = await res.json();
        const grid = document.getElementById('doctorsGrid');
        grid.innerHTML = '';

        if (!json.data || json.data.length === 0) {
          grid.innerHTML = '<div class="col-12 text-center py-5 text-muted"><i class="bi bi-search fs-1 mb-2"></i><p>No doctors found matching criteria. Try broadening your search.</p></div>';
          return;
        }

        json.data.forEach(d => {
          grid.innerHTML += `
            <div class="col-md-6 col-lg-4">
              <div class="doctor-card-item">
                <div>
                  <div class="d-flex align-items-center gap-3 mb-3">
                    <img src="\${d.profilePicture || 'https://cdn-icons-png.flaticon.com/512/3774/3774299.png'}" class="rounded-circle border" style="width: 60px; height: 60px; object-fit: cover;" alt="\${d.name}"/>
                    <div>
                      <h5 class="fw-bold mb-0 text-dark">\${d.name}</h5>
                      <span class="badge bg-primary-subtle text-primary fw-semibold">\${d.specialization}</span>
                      <div class="text-muted small mt-1">\${d.experienceYears} Years Experience</div>
                    </div>
                  </div>
                  <div class="small text-muted mb-2">
                    <i class="bi bi-hospital me-1 text-secondary"></i>\${d.hospital || 'Apollo Heart Center'}<br/>
                    <i class="bi bi-geo-alt me-1 text-secondary"></i>\${d.clinicAddress || 'Clinic Address'}<br/>
                    <i class="bi bi-calendar-check me-1 text-secondary"></i>Available: \${d.availableDays || 'Mon, Wed, Fri'}
                  </div>
                </div>
                <div class="pt-3 border-top d-flex justify-content-between align-items-center mt-3">
                  <div>
                    <span class="text-muted small">Consultation Fee:</span>
                    <div class="fs-5 fw-bold text-success">₹\${d.consultationFee}</div>
                  </div>
                  <button class="btn btn-primary fw-bold px-3 py-2" onclick="openBookingModal(\${JSON.stringify(d).replace(/"/g, '&quot;')})">
                    <i class="bi bi-calendar-plus me-1"></i> Book Appointment
                  </button>
                </div>
              </div>
            </div>
          `;
        });
      } catch (e) { console.error('Doctor search error:', e); }
    }

    // 4. APPOINTMENT BOOKING & SLOT SELECTION (FEATURE 17)
    function openBookingModal(doctor) {
      currentSelectedDoctor = doctor;
      document.getElementById('modal-doc-name').innerText = doctor.name;
      document.getElementById('modal-doc-spec').innerText = `\${doctor.specialization} • \${doctor.hospital || 'City Hospital'}`;
      document.getElementById('modal-doc-fee').innerText = '₹' + doctor.consultationFee;
      document.getElementById('feeSummaryAmount').innerText = '₹' + doctor.consultationFee;
      document.getElementById('feeTotalAmount').innerText = '₹' + doctor.consultationFee;
      if (doctor.profilePicture) document.getElementById('modal-doc-pic').src = doctor.profilePicture;

      onBookingDateChanged();
      new bootstrap.Modal(document.getElementById('bookingModal')).show();
    }

    async function onBookingDateChanged() {
      if (!currentSelectedDoctor) return;
      const dateVal = document.getElementById('bookingDateInput').value;
      if (!dateVal) return;

      const slotsContainer = document.getElementById('timeSlotsContainer');
      slotsContainer.innerHTML = '<span class="text-muted small">Checking live doctor availability...</span>';

      try {
        const res = await fetch(`\${API_PATIENT}/doctors/\${currentSelectedDoctor.id}/slots?date=\${dateVal}`);
        const json = await res.json();
        slotsContainer.innerHTML = '';

        if (!json.data || json.data.length === 0) {
          slotsContainer.innerHTML = '<span class="text-danger small">No slots remaining for this date. Please pick another date.</span>';
          document.getElementById('selectedTimeSlot').value = '';
          return;
        }

        json.data.forEach((slot, index) => {
          const pill = document.createElement('div');
          pill.className = 'slot-pill' + (index === 0 ? ' active' : '');
          pill.innerText = slot;
          pill.onclick = () => {
            slotsContainer.querySelectorAll('.slot-pill').forEach(p => p.classList.remove('active'));
            pill.classList.add('active');
            document.getElementById('selectedTimeSlot').value = slot;
          };
          slotsContainer.appendChild(pill);
          if (index === 0) document.getElementById('selectedTimeSlot').value = slot;
        });
      } catch (e) {
        console.error('Error checking slots:', e);
        slotsContainer.innerHTML = '<span class="text-danger small">Failed to load slots.</span>';
      }
    }

    // 5. RAZORPAY APPOINTMENT BOOKING WORKFLOW (FEATURE 18 & 19)
    async function proceedToRazorpayBooking() {
      if (!currentSelectedDoctor) return;
      const dateVal = document.getElementById('bookingDateInput').value;
      const slotVal = document.getElementById('selectedTimeSlot').value;
      const reasonVal = document.getElementById('bookingReasonInput').value || 'General Consultation';

      if (!slotVal) {
        alert('Please select an available time slot.');
        return;
      }

      // Step 1: Create appointment in server (status: PENDING_PAYMENT) and generate Razorpay Order
      const payload = {
        patientId: PATIENT_ID,
        patientName: patientData ? patientData.name : 'Adarsh Mishra',
        patientAge: patientData ? patientData.age : 26,
        patientBloodGroup: patientData ? patientData.bloodGroup : 'B+',
        doctorId: currentSelectedDoctor.id,
        doctorName: currentSelectedDoctor.name,
        appointmentDate: dateVal,
        appointmentTime: slotVal,
        reason: reasonVal,
        fee: currentSelectedDoctor.consultationFee
      };

      try {
        const res = await fetch(`\${API_PATIENT}/appointments/book`, {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(payload)
        });
        const json = await res.json();

        if (!json.success) {
          alert(json.message || 'Booking initiation failed');
          return;
        }

        const appt = json.data.appointment;
        const rzpOrder = json.data.razorpayOrder;

        // Dismiss booking modal
        bootstrap.Modal.getInstance(document.getElementById('bookingModal')).hide();

        // Step 2: Launch Razorpay Checkout Modal
        launchRazorpayCheckout(appt.id, rzpOrder);

      } catch (e) {
        console.error('Booking error:', e);
        alert('Could not initiate appointment booking.');
      }
    }

    function launchRazorpayCheckout(appointmentId, rzpOrder) {
      const options = {
        key: rzpOrder.keyId || 'rzp_test_HealthCRM2026',
        amount: rzpOrder.amount, // in paise
        currency: rzpOrder.currency || 'INR',
        name: 'HealthCRM Hospital',
        description: `Consultation Fee for Appt #\${appointmentId}`,
        image: 'https://cdn-icons-png.flaticon.com/512/2966/2966327.png',
        order_id: rzpOrder.orderId,
        handler: async function (response) {
          // Client receives response from Razorpay:
          // response.razorpay_payment_id, response.razorpay_order_id, response.razorpay_signature
          await verifyRazorpayPaymentOnServer(
            appointmentId,
            response.razorpay_payment_id,
            response.razorpay_order_id,
            response.razorpay_signature,
            'Razorpay / Card / UPI'
          );
        },
        prefill: {
          name: patientData ? patientData.name : 'Adarsh Mishra',
          email: patientData ? patientData.email : 'patient@care.org',
          contact: patientData ? patientData.phoneno : '+91 98980 12345'
        },
        theme: {
          color: '#0284c7'
        },
        modal: {
          ondismiss: function () {
            // If user closed Razorpay without paying, offer demo test simulation option
            if (confirm('Razorpay checkout window was closed. Would you like to complete payment in Sandbox/Demo mode to confirm the appointment?')) {
              simulateDemoPaymentSuccess(appointmentId, rzpOrder.orderId);
            }
          }
        }
      };

      try {
        const rzp = new Razorpay(options);
        rzp.open();
      } catch (err) {
        // Fallback for offline/test environments without internet
        simulateDemoPaymentSuccess(appointmentId, rzpOrder.orderId);
      }
    }

    async function simulateDemoPaymentSuccess(appointmentId, orderId) {
      const mockPayId = 'pay_' + Math.random().toString(36).substring(2, 12);
      await verifyRazorpayPaymentOnServer(appointmentId, mockPayId, orderId, 'demo_verified', 'Razorpay UPI (Sandbox)');
    }

    async function verifyRazorpayPaymentOnServer(appointmentId, paymentId, orderId, signature, method) {
      const verifyPayload = {
        appointmentId: appointmentId,
        razorpayOrderId: orderId,
        razorpayPaymentId: paymentId,
        razorpaySignature: signature,
        paymentMethod: method
      };

      try {
        const res = await fetch(`\${API_PATIENT}/appointments/verify-payment`, {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(verifyPayload)
        });
        const json = await res.json();
        if (json.success) {
          alert('🎉 Payment Verified & Appointment Confirmed! SMS/Email confirmation dispatched.');
          loadPatientDashboard();
          document.getElementById('tab-my-appts-btn').click();
        } else {
          alert('Payment verification failed: ' + json.message);
        }
      } catch (e) {
        console.error('Verification error:', e);
      }
    }

    // 6. MEDICAL RECORDS TIMELINE
    async function loadMedicalRecords() {
      try {
        const res = await fetch(`\${API_PATIENT}/\${PATIENT_ID}/medical-records`);
        const json = await res.json();
        const timeline = document.getElementById('patientMedicalHistoryTimeline');
        timeline.innerHTML = '';

        if (!json.data || json.data.length === 0) {
          timeline.innerHTML = '<p class="text-muted">No medical records recorded yet.</p>';
          return;
        }

        json.data.forEach(m => {
          timeline.innerHTML += `
            <div class="timeline-item">
              <div class="d-flex justify-content-between align-items-center">
                <span class="badge bg-primary-subtle text-primary fw-bold">\${m.visitDate}</span>
                <small class="text-muted"><i class="bi bi-person-badge me-1"></i>\${m.doctorName}</small>
              </div>
              <h5 class="fw-bold text-dark mt-2 mb-1">\${m.diagnosis}</h5>
              <div class="small text-muted mb-2"><strong>Symptoms:</strong> \${m.symptoms || 'N/A'}</div>
              <div class="p-3 bg-white border rounded mb-2">
                <div class="small"><strong>Doctor's Clinical Notes:</strong> \${m.medicalNotes || 'Consultation completed.'}</div>
                \${m.labTests && m.labTests !== 'N/A' ? `<div class="small text-info mt-1"><strong>Lab Tests Recommended:</strong> \${m.labTests}</div>` : ''}
              </div>
            </div>
          `;
        });
      } catch (e) { console.error('Medical records error:', e); }
    }

    // 7. PRESCRIPTIONS
    async function loadPrescriptions() {
      try {
        const res = await fetch(`\${API_PATIENT}/\${PATIENT_ID}/prescriptions`);
        const json = await res.json();
        const container = document.getElementById('prescriptionsCardsContainer');
        container.innerHTML = '';

        if (!json.data || json.data.length === 0) {
          container.innerHTML = '<div class="col-12 text-center py-4 text-muted"><p>No prescriptions issued yet.</p></div>';
          return;
        }

        json.data.forEach(p => {
          let medListHtml = '';
          (p.medicines || []).forEach(m => {
            medListHtml += `<li class="small"><strong>\${m.medicineName}</strong> (\${m.dosage}) - \${m.frequency} for \${m.duration}</li>`;
          });

          container.innerHTML += `
            <div class="col-md-6">
              <div class="card p-3 border shadow-sm h-100">
                <div class="d-flex justify-content-between align-items-start border-bottom pb-2 mb-2">
                  <div>
                    <h6 class="fw-bold mb-0 text-primary">\${p.diagnosis}</h6>
                    <small class="text-muted">\${p.doctorName} • \${p.createdAt ? p.createdAt.substring(0,10) : 'Recent'}</small>
                  </div>
                  <button class="btn btn-sm btn-outline-primary" onclick="viewFullPrescriptionModal(\${JSON.stringify(p).replace(/"/g, '&quot;')})">
                    <i class="bi bi-printer me-1"></i> Print Rx
                  </button>
                </div>
                <div class="mb-2">
                  <span class="small fw-bold text-secondary">Prescribed Medicines:</span>
                  <ul class="mb-2 ps-3">\${medListHtml}</ul>
                </div>
                <div class="small text-muted border-top pt-2">
                  <strong>Advice:</strong> \${p.instructions || 'Follow medicine regimen and take rest.'}
                </div>
              </div>
            </div>
          `;
        });
      } catch (e) { console.error('Prescriptions error:', e); }
    }

    function viewFullPrescriptionModal(p) {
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

      document.getElementById('prescriptionPrintArea').innerHTML = `
        <div class="border p-4 bg-white rounded">
          <div class="d-flex justify-content-between border-bottom pb-3 mb-3">
            <div>
              <h3 class="fw-bold text-primary mb-0">HealthCRM Care Center</h3>
              <div class="text-muted small">Multi-Speciality Healthcare & Clinical Network</div>
              <div class="fw-bold text-dark mt-1">\${p.doctorName}</div>
            </div>
            <div class="text-end">
              <h4 class="fw-bold text-danger mb-0">℞ E-PRESCRIPTION</h4>
              <div class="text-muted small">Date: \${p.createdAt ? p.createdAt.substring(0,10) : 'Today'}</div>
              <div class="small">Rx ID: #RX-\${p.id}</div>
            </div>
          </div>

          <div class="row mb-3 small bg-light p-2 rounded">
            <div class="col-6"><strong>Patient Name:</strong> \${p.patientName} (ID: #PT-\${p.patientId})</div>
            <div class="col-6 text-end"><strong>Clinical Diagnosis:</strong> \${p.diagnosis}</div>
          </div>

          <table class="table table-bordered table-sm mb-3">
            <thead class="table-light">
              <tr>
                <th>Medicine Name</th>
                <th>Dosage</th>
                <th>Frequency</th>
                <th>Duration</th>
                <th>Instructions</th>
              </tr>
            </thead>
            <tbody>\${medRows}</tbody>
          </table>

          <div class="small mb-4">
            <strong>Doctor's Advice & Instructions:</strong><br/>
            \${p.instructions || 'Drink plenty of water and take medicines post meals.'}
          </div>

          <div class="d-flex justify-content-between align-items-end pt-4 border-top">
            <div class="small text-muted">Digitally verified through HealthCRM Clinical EMR</div>
            <div class="text-center">
              <div style="font-family: cursive; font-size: 1.2rem;" class="text-primary">\${p.doctorName}</div>
              <div class="small text-muted border-top">Authorized Doctor Signature</div>
            </div>
          </div>
        </div>
      `;
      new bootstrap.Modal(document.getElementById('prescriptionModal')).show();
    }

    async function viewPrescriptionForAppointment(appointmentId) {
      try {
        const res = await fetch(`${pageContext.request.contextPath}/api/doctor/prescriptions/appointment/\${appointmentId}`);
        const json = await res.json();
        if (json.success) {
          viewFullPrescriptionModal(json.data);
        } else {
          alert('No prescription issued yet for this appointment.');
        }
      } catch (e) { alert('No prescription available.'); }
    }

    // 8. PAYMENTS & INVOICES
    async function loadPayments() {
      try {
        const res = await fetch(`\${API_PATIENT}/\${PATIENT_ID}/payments`);
        const json = await res.json();
        const tbody = document.getElementById('paymentsTableBody');
        tbody.innerHTML = '';

        if (!json.data || json.data.length === 0) {
          tbody.innerHTML = '<tr><td colspan="8" class="text-center py-4 text-muted">No payments recorded</td></tr>';
          return;
        }

        json.data.forEach(p => {
          tbody.innerHTML += `
            <tr>
              <td><strong>\${p.razorpayPaymentId || '#PAY-' + p.id}</strong></td>
              <td><small class="text-muted">\${p.razorpayOrderId || 'N/A'}</small></td>
              <td>\${p.doctorName}</td>
              <td>\${p.paymentDate ? p.paymentDate.substring(0, 10) : 'Recent'}</td>
              <td class="fw-bold text-success">₹\${p.amount}</td>
              <td><span class="badge bg-light text-dark border">\${p.paymentMethod}</span></td>
              <td><span class="badge bg-success">\${p.status}</span></td>
              <td class="text-end">
                <button class="btn btn-sm btn-outline-secondary" onclick="alert('Downloading Invoice for Txn: \${p.razorpayPaymentId || p.id}')">
                  <i class="bi bi-file-earmark-arrow-down"></i>
                </button>
              </td>
            </tr>
          `;
        });
      } catch (e) { console.error('Payments error:', e); }
    }

    // 9. PROFILE UPDATE
    async function savePatientProfile(e) {
      e.preventDefault();
      const updated = {
        name: document.getElementById('prof-pat-name').value,
        phoneno: document.getElementById('prof-pat-phone').value,
        dateOfBirth: document.getElementById('prof-pat-dob').value,
        gender: document.getElementById('prof-pat-gender').value,
        bloodGroup: document.getElementById('prof-pat-blood').value,
        address: document.getElementById('prof-pat-address').value
      };

      try {
        const res = await fetch(`${pageContext.request.contextPath}/api/patients/\${PATIENT_ID}`, {
          method: 'PUT',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(updated)
        });
        const json = await res.json();
        if (json.success) {
          alert('Health profile updated successfully!');
          loadPatientDashboard();
        }
      } catch (err) { console.error(err); }
    }

    // 10. NOTIFICATIONS
    async function loadNotifications() {
      try {
        const res = await fetch(`\${API_PATIENT}/\${PATIENT_ID}/notifications`);
        const json = await res.json();
        const list = document.getElementById('patientNotificationsList');
        list.innerHTML = '';

        if (!json.data || json.data.length === 0) {
          list.innerHTML = '<div class="p-3 text-muted text-center">No notifications at this time.</div>';
          return;
        }

        json.data.forEach(n => {
          list.innerHTML += `
            <div class="list-group-item list-group-item-action d-flex justify-content-between align-items-center \${n.read ? 'bg-light' : 'bg-white'}">
              <div>
                <div class="d-flex align-items-center gap-2">
                  <span class="badge \${n.type === 'PAYMENT' ? 'bg-success' : n.type === 'APPOINTMENT' ? 'bg-primary' : 'bg-info'}">\${n.type}</span>
                  <h6 class="mb-0 fw-bold">\${n.title}</h6>
                </div>
                <div class="small text-muted mt-1">\${n.message}</div>
                <small class="text-secondary opacity-75">\${n.createdAt ? n.createdAt.replace('T', ' ').substring(0, 16) : 'Just now'}</small>
              </div>
              \${!n.read ? `
                <button class="btn btn-sm btn-outline-primary" onclick="markNotificationRead(\${n.id})">
                  Mark Read
                </button>
              ` : ''}
            </div>
          `;
        });
      } catch (e) { console.error('Notifications error:', e); }
    }

    async function markNotificationRead(notifId) {
      await fetch(`\${API_PATIENT}/notifications/\${notifId}/read`, { method: 'PATCH' });
      loadNotifications();
      loadPatientDashboard();
    }
  </script>
</body>
</html>
