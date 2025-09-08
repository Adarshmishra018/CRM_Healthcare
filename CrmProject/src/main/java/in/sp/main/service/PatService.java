package in.sp.main.service;

import in.sp.beans.Patients;

public interface PatService {

	public boolean addPatService(Patients pat); //if patient sucessful register then true else false 
	public Patients loginUser(String email,String password);
}
