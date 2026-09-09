package in.sp.main.repository;

import in.sp.main.entity.Prescription;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PrescriptionRepository extends JpaRepository<Prescription, Integer> {

    Optional<Prescription> findByAppointmentId(int appointmentId);

    List<Prescription> findByDoctorId(int doctorId);

    List<Prescription> findByPatientId(int patientId);
}
