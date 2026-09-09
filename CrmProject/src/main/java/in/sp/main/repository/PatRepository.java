//package in.sp.main.repository;
//
//import org.springframework.data.jpa.repository.JpaRepository;
////import org.springframework.stereotype.Repository;
//import org.springframework.stereotype.Repository;
//
//import in.sp.main.entity.Patients;
//
////custom repository interface that extends JPA repository interface->it provides crud operation related methods so we use it
//
//@Repository
//public interface PatRepository extends JpaRepository<Patients ,Integer>{ //name and id
//	Patients findByEmail(String email);
//}

package in.sp.main.repository;

import in.sp.main.entity.Patients;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PatRepository extends JpaRepository<Patients, Integer> {

    Optional<Patients> findByEmail(String email);
    boolean existsByEmail(String email);
    List<Patients> findByDiseaseIgnoreCase(String disease);
    
    @Query("SELECT p FROM Patients p WHERE " +
           "LOWER(p.name) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(p.disease) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(p.email) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(p.phoneno) LIKE LOWER(CONCAT('%', :query, '%'))")
    List<Patients> searchPatients(@Param("query") String query);

    List<Patients> findByNameContainingIgnoreCaseOrDiseaseContainingIgnoreCaseOrEmailContainingIgnoreCase(
        String name, 
        String disease, 
        String email
    );
    long countByStatus(String status);
}
