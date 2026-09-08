//package in.sp.main.service;
//
//import in.sp.main.entity.Patients;
//
//public interface PatService {
//
//	public boolean addPatService(Patients pat); //if patient sucessful register then true else false 
//	public Patients loginUser(String email,String password);
//}





package in.sp.main.service;

import in.sp.main.entity.Patients;
import java.util.List;
import java.util.Optional;

public interface PatService {

    boolean addPatService(Patients pat);

    Patients registerPatient(Patients pat);

    Patients loginUser(String email, String rawPassword);

    List<Patients> getAllPatients();

    Optional<Patients> getPatientById(int id);

    Patients updatePatient(int id, Patients updatedData);

    boolean deletePatient(int id);

    List<Patients> searchPatients(String query);

    long getTotalPatientCount();
}
