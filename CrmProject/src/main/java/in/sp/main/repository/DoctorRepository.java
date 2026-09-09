package in.sp.main.repository;

import in.sp.main.entity.Doctor;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DoctorRepository extends JpaRepository<Doctor, Integer> {

    Optional<Doctor> findByEmail(String email);

    boolean existsByEmail(String email);

    List<Doctor> findByStatus(String status);

    long countByStatus(String status);

    @Query("SELECT d FROM Doctor d WHERE " +
           "LOWER(d.name) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.specialization) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.department) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.hospital) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.clinicAddress) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.licenseNumber) LIKE LOWER(CONCAT('%', :query, '%'))")
    List<Doctor> searchDoctors(@Param("query") String query);

    @Query("SELECT d FROM Doctor d WHERE " +
           "(:query IS NULL OR :query = '' OR " +
           "LOWER(d.name) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.specialization) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.department) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.hospital) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.clinicAddress) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(d.availableDays) LIKE LOWER(CONCAT('%', :query, '%'))) AND " +
           "(:maxFee IS NULL OR d.consultationFee <= :maxFee) AND " +
           "(:minExperience IS NULL OR d.experienceYears >= :minExperience)")
    List<Doctor> filterDoctors(@Param("query") String query, 
                               @Param("maxFee") Double maxFee, 
                               @Param("minExperience") Integer minExperience);
}
