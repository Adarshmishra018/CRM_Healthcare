package in.sp.main.repository;

import org.springframework.data.jpa.repository.JpaRepository;
//import org.springframework.stereotype.Repository;
import org.springframework.stereotype.Repository;

import in.sp.beans.Patients;

//custom repository interface that extends JPA repository interface->it provides crud operation related methods so we use it

@Repository
public interface PatRepository extends JpaRepository<Patients ,Integer>{ //name and id
	Patients findByEmail(String email);
}
