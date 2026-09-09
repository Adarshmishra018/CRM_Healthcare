package in.sp.main.repository;

import in.sp.main.entity.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface AppointmentRepository extends JpaRepository<Appointment, Integer> {

    long countByStatus(String status);

    long countByAppointmentDate(LocalDate date);

    long countByPaymentStatus(String paymentStatus);

    @Query("SELECT SUM(a.fee) FROM Appointment a WHERE a.paymentStatus = 'PAID'")
    Double sumPaidRevenue();

    @Query("SELECT SUM(a.fee) FROM Appointment a WHERE a.paymentStatus = 'PENDING'")
    Double sumPendingPayments();

    // Doctor specific queries
    List<Appointment> findByDoctorId(int doctorId);

    List<Appointment> findByDoctorIdAndAppointmentDate(int doctorId, LocalDate date);

    long countByDoctorIdAndAppointmentDate(int doctorId, LocalDate date);

    long countByDoctorIdAndStatus(int doctorId, String status);

    @Query("SELECT SUM(a.fee) FROM Appointment a WHERE a.doctorId = :doctorId AND a.paymentStatus = 'PAID'")
    Double sumPaidRevenueByDoctorId(@Param("doctorId") int doctorId);

    @Query("SELECT COUNT(DISTINCT a.patientId) FROM Appointment a WHERE a.doctorId = :doctorId")
    Long countDistinctPatientsByDoctorId(@Param("doctorId") int doctorId);

    @Query("SELECT a FROM Appointment a WHERE a.doctorId = :doctorId AND a.appointmentDate > :today AND a.status != 'CANCELLED' ORDER BY a.appointmentDate ASC")
    List<Appointment> findUpcomingAppointmentsByDoctorId(@Param("doctorId") int doctorId, @Param("today") LocalDate today);

    @Query("SELECT a FROM Appointment a WHERE a.doctorId = :doctorId AND a.status = :status ORDER BY a.appointmentDate DESC")
    List<Appointment> findByDoctorIdAndStatusOrderDesc(@Param("doctorId") int doctorId, @Param("status") String status);

    // Patient specific queries
    List<Appointment> findByPatientIdOrderByAppointmentDateDesc(int patientId);

    List<Appointment> findByPatientIdAndAppointmentDateGreaterThanEqualOrderByAppointmentDateAsc(int patientId, LocalDate today);

    List<Appointment> findByPatientIdAndStatusOrderByAppointmentDateDesc(int patientId, String status);

    // Slot checking query
    List<Appointment> findByDoctorIdAndAppointmentDateAndStatusNot(int doctorId, LocalDate appointmentDate, String status);

    java.util.Optional<Appointment> findByRazorpayOrderId(String razorpayOrderId);
}
