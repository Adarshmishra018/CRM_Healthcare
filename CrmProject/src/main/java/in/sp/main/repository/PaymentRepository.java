package in.sp.main.repository;

import in.sp.main.entity.Payment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PaymentRepository extends JpaRepository<Payment, Integer> {

    List<Payment> findByPatientIdOrderByPaymentDateDesc(int patientId);

    List<Payment> findByDoctorIdOrderByPaymentDateDesc(int doctorId);

    Optional<Payment> findByAppointmentId(int appointmentId);

    Optional<Payment> findByRazorpayOrderId(String razorpayOrderId);

    Optional<Payment> findByRazorpayPaymentId(String razorpayPaymentId);
}
