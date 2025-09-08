package in.sp.main.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import in.sp.beans.Patients;
import in.sp.main.repository.PatRepository;


@Service
public class PatServiceImpl implements PatService{

	@Autowired
	private PatRepository patRepository;//reference of implemented class
	
	
	
	@Override
	public Patients loginUser(String email, String password) {
		Patients Validpatients=patRepository.findByEmail(email);
		if(Validpatients!=null && Validpatients.getPassword().equals(password)) {
			return Validpatients;
		}
		return null;
	}



	@Override
	public boolean addPatService(Patients patients) {//we have to call this method in controller to save the data in user object
	//	boolean status=false;
		
		try {
			patRepository.save(patients);
			//status=true;
			return true;
		}
		catch(Exception e) {
			//status=false;
			e.printStackTrace();
			return false;
					
		}
		
		//return status;
	}

	
}
