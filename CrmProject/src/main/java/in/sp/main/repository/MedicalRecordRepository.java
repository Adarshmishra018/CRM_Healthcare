package in.sp.main.repository;

import in.sp.main.entity.MedicalRecord;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface MedicalRecordRepository extends JpaRepository<MedicalRecord, Integer> {

    List<MedicalRecord> findByPatientIdOrderByVisitDateDesc(int patientId);

    List<MedicalRecord> findByDoctorId(int doctorId);
}
