package in.sp.main.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
//import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestParam;

import in.sp.beans.Patients;
//import in.sp.main.service.PatService;
import in.sp.main.service.PatService;


@Controller
public class MainController {
	
	
	@Autowired
	PatService patService;
	
	@GetMapping("/index")
	public String openIndexPage() {
		
		return "index";
		
	}
	
	
	@GetMapping("/ContactUs")
	public String openContactUsPage() {
		
		return "ContactUs";
		
	}
	@GetMapping("/AboutUs")
	public String openAboutUsPage() {
		
		return "AboutUs";
		
	}
	
	@GetMapping("/Admin")
	public String Admin() {
		
		return "Admin";
		
	}
	
	@GetMapping("/PatientList")
	public String PatientList() {
		
		return "PatientList";
		
	}
	
	
	
	/*
	@PostMapping("/addPatientForm")
	public String RegisterPatient(
			@RequestParam("name") String myname,				//add value to login orm
			@RequestParam("last_name") String mydisease,
			@RequestParam("email") String myemail,
			@RequestParam("password") String mypassword,
			@RequestParam("phoneno") String myphnno,
			Model model
			) {
		Patients pat=new Patients();
	       pat.setName(myname);
	       pat.setDisease(mydisease);
	       pat.setEmail(myemail);
	       pat.setPassword(mypassword);
	       pat.setPhoneno(myphnno);
	       
	       boolean status=patService.addPatService(pat);
	       if(status) {
	    	   model.addAttribute("model_success","Patient added successfully");
	       }
	       else {
	    	   model.addAttribute("model_error","Patient not added due to error");
	       }
	       
		return "Add-Patient";
		
	}*/
	
	
	@GetMapping("/login")
	public String openLoginPage(Model model) {
		model.addAttribute("patients",new Patients());
		return "login";
		
	}

	
	
	@PostMapping("/loginform")
	public String submitLoginForm(@ModelAttribute("patients") Patients patients) {
		Patients Validpatients=patService.loginUser(patients.getEmail(), patients.getPassword());
		if(Validpatients!= null)
		{
			return ""
		}
		return "";
		/*@RequestParam("username") String myemail,
		@RequestParam("password") String mypass,
		Model model
		) {
		String page="login";
		if(myemail.equals("admin") && mypass.equals("admin") ) {
			page="Admin";
		}else {
			model.addAttribute("model_error","Email id and password didn't match");
			page="login";
		}
		
		return page;*/
		
	}
	@GetMapping("/AddPatient")
	public String AddPatient(Model model) {
		model.addAttribute("patients",new Patients());
		return "AddPatient";
	}

	@PostMapping("/regForm")
	public String submitRegForm(@ModelAttribute("patients") Patients patients,Model model) {   //fetch user attribute
		boolean status=patService.addPatService(patients);
		
		if(status) {
			model.addAttribute("sucessMsg","User registered sucessfully");
		}
		else {
			model.addAttribute("errorMsg","User not registered due to some error");
		}
		return "AddPatient";
	}
	
}
	

