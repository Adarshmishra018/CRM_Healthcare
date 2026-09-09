package in.sp.main.entity;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "medical_records")
public class MedicalRecord {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column
    private int appointmentId;

    @Column(nullable = false)
    private int doctorId;

    @Column
    private String doctorName;

    @Column(nullable = false)
    private int patientId;

    @Column(nullable = false)
    private String patientName;

    @Column(nullable = false)
    private LocalDate visitDate;

    @Column(nullable = false, length = 150)
    private String diagnosis; // e.g. Viral Fever

    @Column(columnDefinition = "TEXT")
    private String symptoms; // e.g. Fever, Headache, Body Pain

    @Column(columnDefinition = "TEXT")
    private String medicalNotes;

    @Column(length = 255)
    private String labTests; // e.g. CBC, Urine Routine

    @Column
    private LocalDate followUpDate; // e.g. After 5 days

    @Column(name = "created_at")
    private LocalDateTime createdAt = LocalDateTime.now();

    public MedicalRecord() {}

    public MedicalRecord(int appointmentId, int doctorId, String doctorName, int patientId, 
                         String patientName, LocalDate visitDate, String diagnosis, String symptoms, 
                         String medicalNotes, String labTests, LocalDate followUpDate) {
        this.appointmentId = appointmentId;
        this.doctorId = doctorId;
        this.doctorName = doctorName;
        this.patientId = patientId;
        this.patientName = patientName;
        this.visitDate = visitDate;
        this.diagnosis = diagnosis;
        this.symptoms = symptoms;
        this.medicalNotes = medicalNotes;
        this.labTests = labTests;
        this.followUpDate = followUpDate;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getAppointmentId() { return appointmentId; }
    public void setAppointmentId(int appointmentId) { this.appointmentId = appointmentId; }
    public int getDoctorId() { return doctorId; }
    public void setDoctorId(int doctorId) { this.doctorId = doctorId; }
    public String getDoctorName() { return doctorName; }
    public void setDoctorName(String doctorName) { this.doctorName = doctorName; }
    public int getPatientId() { return patientId; }
    public void setPatientId(int patientId) { this.patientId = patientId; }
    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }
    public LocalDate getVisitDate() { return visitDate; }
    public void setVisitDate(LocalDate visitDate) { this.visitDate = visitDate; }
    public String getDiagnosis() { return diagnosis; }
    public void setDiagnosis(String diagnosis) { this.diagnosis = diagnosis; }
    public String getSymptoms() { return symptoms; }
    public void setSymptoms(String symptoms) { this.symptoms = symptoms; }
    public String getMedicalNotes() { return medicalNotes; }
    public void setMedicalNotes(String medicalNotes) { this.medicalNotes = medicalNotes; }
    public String getLabTests() { return labTests; }
    public void setLabTests(String labTests) { this.labTests = labTests; }
    public LocalDate getFollowUpDate() { return followUpDate; }
    public void setFollowUpDate(LocalDate followUpDate) { this.followUpDate = followUpDate; }
    public LocalDateTime getCreatedAt() { return createdAt; }
}
