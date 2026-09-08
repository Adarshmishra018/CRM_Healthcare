//package in.sp.main.service;
//
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Service;
//
//import in.sp.main.entity.Patients;
//import in.sp.main.repository.PatRepository;
//
//
//@Service
//public class PatServiceImpl implements PatService{
//
//	@Autowired
//	private PatRepository patRepository;//reference of implemented class
//	
//	
//	
//	@Override
//	public Patients loginUser(String email, String password) {
//		Patients Validpatients=patRepository.findByEmail(email);
//		if(Validpatients!=null && Validpatients.getPassword().equals(password)) {
//			return Validpatients;
//		}
//		return null;
//	}
//
//
//
//	@Override
//	public boolean addPatService(Patients patients) {//we have to call this method in controller to save the data in user object
//	//	boolean status=false;
//		
//		try {
//			patRepository.save(patients);
//			//status=true;
//			return true;
//		}
//		catch(Exception e) {
//			//status=false;
//			e.printStackTrace();
//			return false;
//					
//		}
//		
//		//return status;
//	}
//
//	
//}











package in.sp.main.service;

import in.sp.main.entity.Patients;
import in.sp.main.repository.PatRepository;
import in.sp.main.exception.ResourceNotFoundException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class PatServiceImpl implements PatService {

    private static final Logger log = LoggerFactory.getLogger(PatServiceImpl.class);

    @Autowired
    private PatRepository patRepository;

    // Fast SHA-256 password hashing (requires no external dependencies)
    private String hashPassword(String rawPassword) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] encodedhash = digest.digest(rawPassword.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder(2 * encodedhash.length);
            for (byte b : encodedhash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (Exception e) {
            log.error("Error hashing password", e);
            return rawPassword;
        }
    }

    @Override
    public boolean addPatService(Patients patients) {
        try {
            registerPatient(patients);
            return true;
        } catch (Exception e) {
            log.error("Failed to add patient: {}", e.getMessage());
            return false;
        }
    }

    @Override
    public Patients registerPatient(Patients patients) {
        if (patRepository.existsByEmail(patients.getEmail())) {
            throw new IllegalArgumentException("Email " + patients.getEmail() + " is already registered.");
        }
        // Hash password before persisting
        patients.setPassword(hashPassword(patients.getPassword()));
        return patRepository.save(patients);
    }

    @Override
    @Transactional(readOnly = true)
    public Patients loginUser(String email, String rawPassword) {
        Optional<Patients> patientOpt = patRepository.findByEmail(email);
        if (patientOpt.isPresent()) {
            Patients patient = patientOpt.get();
            String hashedAttempt = hashPassword(rawPassword);
            // Matches hashed password or legacy plaintext
            if (patient.getPassword().equals(hashedAttempt) || patient.getPassword().equals(rawPassword)) {
                return patient;
            }
        }
        return null;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Patients> getAllPatients() {
        return patRepository.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Patients> getPatientById(int id) {
        return patRepository.findById(id);
    }

    @Override
    public Patients updatePatient(int id, Patients updatedData) {
        Patients existing = patRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Patient with ID " + id + " not found"));

        existing.setName(updatedData.getName());
        existing.setDisease(updatedData.getDisease());
        existing.setPhoneno(updatedData.getPhoneno());
        if (updatedData.getGender() != null) existing.setGender(updatedData.getGender());
        if (updatedData.getAge() != null) existing.setAge(updatedData.getAge());
        if (updatedData.getStatus() != null) existing.setStatus(updatedData.getStatus());

        return patRepository.save(existing);
    }

    @Override
    public boolean deletePatient(int id) {
        if (!patRepository.existsById(id)) {
            throw new ResourceNotFoundException("Patient with ID " + id + " not found");
        }
        patRepository.deleteById(id);
        return true;
    }

//    @Override
//    @Transactional(readOnly = true)
//    public List<Patients> searchPatients(String query) {
//        if (query == null || query.trim().isEmpty()) {
//            return patRepository.findAll();
//        }
//        return patRepository.searchPatients(query.trim());
//    }

    
    @Override
    public List<Patients> searchPatients(String query) {
        if (query == null || query.trim().isEmpty()) {
            return patRepository.findAll(); // Standard built-in JPA method
        }
        // Passes the search keyword to all 3 fields
        return patRepository.findByNameContainingIgnoreCaseOrDiseaseContainingIgnoreCaseOrEmailContainingIgnoreCase(
            query, query, query
        );
    }

    
    
    @Override
    @Transactional(readOnly = true)
    public long getTotalPatientCount() {
        return patRepository.count();
    }
}

