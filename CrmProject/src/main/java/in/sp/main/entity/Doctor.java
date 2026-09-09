package in.sp.main.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "doctors")
public class Doctor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(nullable = false, length = 100)
    private String name = "Dr. Rahul Sharma";

    @Column(length = 255)
    private String profilePicture = "https://cdn-icons-png.flaticon.com/512/3774/3774299.png";

    @Column(nullable = false, length = 100)
    private String specialization = "Cardiologist";

    @Column(length = 100)
    private String qualification = "MBBS, MD (Cardiology), FACC";

    @Column(length = 100)
    private String department = "Cardiology";

    @Column(nullable = false, unique = true, length = 120)
    private String email = "rahul.sharma@hospital.org";

    @Column(nullable = false, length = 20)
    private String phoneno = "+91 98765 43210";

    @Column(length = 50)
    private String licenseNumber = "MCI-48291";

    @Column
    private int experienceYears = 12;

    @Column(columnDefinition = "TEXT")
    private String about = "Senior Interventional Cardiologist specializing in preventive cardiology and heart rhythm disorders.";

    @Column
    private double consultationFee = 800.0; // ₹800

    @Column(length = 150)
    private String hospital = "Apollo Heart Center";

    @Column(length = 255)
    private String clinicAddress = "Suite 402, Metro Medical Chambers, MG Road";

    @Column(length = 150)
    private String availableDays = "Monday, Wednesday, Friday";

    @Column(length = 100)
    private String availableTime = "10:00 AM - 02:00 PM";

    @Column(nullable = false, length = 30)
    private String status = "APPROVED"; // PENDING, APPROVED, REJECTED, INACTIVE

    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    public Doctor() {}

    public Doctor(String name, String specialization, String qualification, String department, String email, 
                  String phoneno, String licenseNumber, int experienceYears, double consultationFee, 
                  String hospital, String clinicAddress, String availableDays, String availableTime, String status) {
        this.name = name;
        this.specialization = specialization;
        this.qualification = qualification;
        this.department = department;
        this.email = email;
        this.phoneno = phoneno;
        this.licenseNumber = licenseNumber;
        this.experienceYears = experienceYears;
        this.consultationFee = consultationFee;
        this.hospital = hospital;
        this.clinicAddress = clinicAddress;
        this.availableDays = availableDays;
        this.availableTime = availableTime;
        this.status = status;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getProfilePicture() { return profilePicture; }
    public void setProfilePicture(String profilePicture) { this.profilePicture = profilePicture; }
    public String getSpecialization() { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }
    public String getQualification() { return qualification; }
    public void setQualification(String qualification) { this.qualification = qualification; }
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhoneno() { return phoneno; }
    public void setPhoneno(String phoneno) { this.phoneno = phoneno; }
    public String getLicenseNumber() { return licenseNumber; }
    public void setLicenseNumber(String licenseNumber) { this.licenseNumber = licenseNumber; }
    public int getExperienceYears() { return experienceYears; }
    public void setExperienceYears(int experienceYears) { this.experienceYears = experienceYears; }
    public String getAbout() { return about; }
    public void setAbout(String about) { this.about = about; }
    public double getConsultationFee() { return consultationFee; }
    public void setConsultationFee(double consultationFee) { this.consultationFee = consultationFee; }
    public String getHospital() { return hospital; }
    public void setHospital(String hospital) { this.hospital = hospital; }
    public String getClinicAddress() { return clinicAddress; }
    public void setClinicAddress(String clinicAddress) { this.clinicAddress = clinicAddress; }
    public String getAvailableDays() { return availableDays; }
    public void setAvailableDays(String availableDays) { this.availableDays = availableDays; }
    public String getAvailableTime() { return availableTime; }
    public void setAvailableTime(String availableTime) { this.availableTime = availableTime; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public LocalDateTime getCreatedAt() { return createdAt; }
}
