package in.sp.main.config;

import in.sp.main.entity.*;
import in.sp.main.repository.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.time.LocalDate;

@Component
public class DataInitializer implements CommandLineRunner {

    private final PatRepository patRepository;
    private final DoctorRepository doctorRepository;
    private final AppointmentRepository appointmentRepository;
    private final MedicalRecordRepository medicalRecordRepository;
    private final PrescriptionRepository prescriptionRepository;
    private final MedicineRepository medicineRepository;
    private final PaymentRepository paymentRepository;
    private final NotificationRepository notificationRepository;

    public DataInitializer(PatRepository patRepository, 
                           DoctorRepository doctorRepository, 
                           AppointmentRepository appointmentRepository,
                           MedicalRecordRepository medicalRecordRepository,
                           PrescriptionRepository prescriptionRepository,
                           MedicineRepository medicineRepository,
                           PaymentRepository paymentRepository,
                           NotificationRepository notificationRepository) {
        this.patRepository = patRepository;
        this.doctorRepository = doctorRepository;
        this.appointmentRepository = appointmentRepository;
        this.medicalRecordRepository = medicalRecordRepository;
        this.prescriptionRepository = prescriptionRepository;
        this.medicineRepository = medicineRepository;
        this.paymentRepository = paymentRepository;
        this.notificationRepository = notificationRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        // Seed default Doctor if empty
        if (doctorRepository.count() == 0) {
            Doctor doc1 = new Doctor();
            doc1.setName("Dr. Rahul Sharma");
            doc1.setSpecialization("Cardiologist");
            doc1.setQualification("MBBS, MD (Cardiology), FACC");
            doc1.setDepartment("Cardiology");
            doc1.setEmail("dr.rahul@hospital.org");
            doc1.setPhoneno("+91 98765 43210");
            doc1.setLicenseNumber("MCI-48291");
            doc1.setExperienceYears(12);
            doc1.setConsultationFee(800.0);
            doc1.setHospital("Apollo Heart Center");
            doc1.setClinicAddress("Suite 402, Metro Medical Chambers, MG Road");
            doc1.setAvailableDays("Monday, Wednesday, Friday");
            doc1.setAvailableTime("10:00 AM - 02:00 PM");
            doc1.setStatus("APPROVED");
            doctorRepository.save(doc1);

            Doctor doc2 = new Doctor();
            doc2.setName("Dr. Jane Doe");
            doc2.setSpecialization("General Physician");
            doc2.setQualification("MBBS, MD (Medicine)");
            doc2.setDepartment("General Medicine");
            doc2.setEmail("dr.jane@hospital.org");
            doc2.setPhoneno("+91 98111 22334");
            doc2.setLicenseNumber("MED-LIC-8821");
            doc2.setExperienceYears(8);
            doc2.setConsultationFee(500.0);
            doc2.setHospital("City Central Hospital");
            doc2.setClinicAddress("44 Park Avenue, Health Plaza");
            doc2.setAvailableDays("Tuesday, Thursday, Saturday");
            doc2.setAvailableTime("02:00 PM - 06:00 PM");
            doc2.setStatus("APPROVED");
            doctorRepository.save(doc2);
        }

        // Seed sample patients if empty
        if (patRepository.count() == 0) {
            Patients p1 = new Patients("Adarsh Mishra", "Cardiology Follow-up", "adarsh.mishra@care.org", "pass123", "+91 98980 12345");
            p1.setAge(26);
            p1.setGender("Male");
            p1.setStatus("Active");
            patRepository.save(p1);

            Patients p2 = new Patients("Eleanor Vance", "Hypertension", "eleanor.v@care.org", "pass123", "+91 98765 00001");
            p2.setAge(45);
            p2.setGender("Female");
            p2.setStatus("Active");
            patRepository.save(p2);
        }

        // Seed doctor appointments if empty
        if (appointmentRepository.count() == 0) {
            LocalDate today = LocalDate.now();

            // Today's appointments for Dr. Rahul (doctorId = 1)
            appointmentRepository.save(new Appointment(1, 1, "Adarsh Mishra", 26, "B+", "Dr. Rahul Sharma", 
                    today, "10:30 AM", "Chest Discomfort & Fatigue", "ACCEPTED", 800.0, "PAID"));

            appointmentRepository.save(new Appointment(1, 2, "Eleanor Vance", 45, "O+", "Dr. Rahul Sharma", 
                    today, "11:45 AM", "High Blood Pressure Check", "PENDING", 800.0, "PENDING"));

            // Upcoming appointments
            appointmentRepository.save(new Appointment(1, 1, "Adarsh Mishra", 26, "B+", "Dr. Rahul Sharma", 
                    today.plusDays(3), "10:00 AM", "ECG Follow-up", "PENDING", 800.0, "PENDING"));

            // Completed appointment
            appointmentRepository.save(new Appointment(1, 1, "Adarsh Mishra", 26, "B+", "Dr. Rahul Sharma", 
                    today.minusDays(8), "04:00 PM", "Viral Infection", "COMPLETED", 800.0, "PAID"));

            // Cancelled appointment
            appointmentRepository.save(new Appointment(1, 2, "Eleanor Vance", 45, "O+", "Dr. Rahul Sharma", 
                    today.minusDays(15), "02:00 PM", "Routine Consultation", "CANCELLED", 800.0, "PENDING"));
        }

        // Seed previous medical history for Adarsh Mishra (patientId = 1)
        if (medicalRecordRepository.count() == 0) {
            medicalRecordRepository.save(new MedicalRecord(
                    0, 1, "Dr. Rahul Sharma", 1, "Adarsh Mishra", 
                    LocalDate.of(2026, 8, 10), "Fever", "High temperature, Chills", 
                    "Patient advised bed rest and hydration.", "Blood Routine (CBC)", LocalDate.of(2026, 8, 15)));

            medicalRecordRepository.save(new MedicalRecord(
                    0, 1, "Dr. Rahul Sharma", 1, "Adarsh Mishra", 
                    LocalDate.of(2026, 8, 20), "Cold & Congestion", "Runny nose, Sore throat", 
                    "Steam inhalation recommended twice daily.", "N/A", LocalDate.of(2026, 8, 25)));

            medicalRecordRepository.save(new MedicalRecord(
                    0, 1, "Dr. Rahul Sharma", 1, "Adarsh Mishra", 
                    LocalDate.of(2026, 9, 1), "Headache", "Throbbing frontal headache, Eye strain", 
                    "Stress-induced tension headache. Screen time reduction advised.", "Eye Examination", LocalDate.of(2026, 9, 8)));
        }

        // Seed sample prescription with medicines
        if (prescriptionRepository.count() == 0) {
            Prescription p = new Prescription(1, 1, "Dr. Rahul Sharma", 1, "Adarsh Mishra", 
                    "Viral Fever", "Drink warm water, take prescribed medicines after meals.");
            Prescription savedP = prescriptionRepository.save(p);

            Medicine m1 = new Medicine("Paracetamol 500mg", "500mg", "1-0-1", "5 days", "After food");
            m1.setPrescription(savedP);
            medicineRepository.save(m1);

            Medicine m2 = new Medicine("Cetirizine 10mg", "10mg", "0-0-1", "3 days", "At bedtime");
            m2.setPrescription(savedP);
            medicineRepository.save(m2);
        }

        // Seed sample payments
        if (paymentRepository.count() == 0) {
            paymentRepository.save(new Payment(
                    1, 1, "Adarsh Mishra", 1, "Dr. Rahul Sharma",
                    "order_sample1001", "pay_sample2001", "demo_verified",
                    800.0, "INR", "SUCCESS", "Razorpay / UPI"
            ));

            paymentRepository.save(new Payment(
                    4, 1, "Adarsh Mishra", 1, "Dr. Rahul Sharma",
                    "order_sample1002", "pay_sample2002", "demo_verified",
                    800.0, "INR", "SUCCESS", "Credit Card"
            ));
        }

        // Seed sample notifications for Adarsh Mishra
        if (notificationRepository.count() == 0) {
            notificationRepository.save(new Notification(
                    "PATIENT", 1, "Appointment Confirmed",
                    "Your consultation with Dr. Rahul Sharma is scheduled for today at 10:30 AM.",
                    "APPOINTMENT"
            ));

            notificationRepository.save(new Notification(
                    "PATIENT", 1, "Payment Received",
                    "Payment of ₹800 was successfully processed via Razorpay (Txn: pay_sample2001).",
                    "PAYMENT"
            ));

            notificationRepository.save(new Notification(
                    "PATIENT", 1, "Prescription Ready",
                    "Dr. Rahul Sharma has issued your e-prescription for Viral Fever.",
                    "PRESCRIPTION"
            ));
        }
    }
}
