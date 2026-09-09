//package in.sp.main.controllers;
//
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.ModelAttribute;
//import org.springframework.web.bind.annotation.PostMapping;
////import org.springframework.web.bind.annotation.RequestParam;
//import org.springframework.web.bind.annotation.RequestParam;
//
//import in.sp.main.entity.Patients;
////import in.sp.main.service.PatService;
//import in.sp.main.service.PatService;
//
//
//@Controller
//public class MainController {
//	
//	
//	@Autowired
//	PatService patService;
//	
//	@GetMapping("/index")
//	public String openIndexPage() {
//		return "index";	
//	}
//	
//	
//	@GetMapping("/ContactUs")
//	public String openContactUsPage() {	
//		return "ContactUs";
//		
//	}
//	@GetMapping("/AboutUs")
//	public String openAboutUsPage() {
//		
//		return "AboutUs";
//		
//	}
//	
//	@GetMapping("/Admin")
//	public String Admin() {
//		
//		return "Admin";
//		
//	}
//	
//	@GetMapping("/PatientList")
//	public String PatientList() {
//		
//		return "PatientList";
//		
//	}
//	
//	
//	
//	/*
//	@PostMapping("/addPatientForm")
//	public String RegisterPatient(
//			@RequestParam("name") String myname,				//add value to login orm
//			@RequestParam("last_name") String mydisease,
//			@RequestParam("email") String myemail,
//			@RequestParam("password") String mypassword,
//			@RequestParam("phoneno") String myphnno,
//			Model model
//			) {
//		Patients pat=new Patients();
//	       pat.setName(myname);
//	       pat.setDisease(mydisease);
//	       pat.setEmail(myemail);
//	       pat.setPassword(mypassword);
//	       pat.setPhoneno(myphnno);
//	       
//	       boolean status=patService.addPatService(pat);
//	       if(status) {
//	    	   model.addAttribute("model_success","Patient added successfully");
//	       }
//	       else {
//	    	   model.addAttribute("model_error","Patient not added due to error");
//	       }
//	       
//		return "Add-Patient";
//		
//	}*/
//	
//	
//	@GetMapping("/login")
//	public String openLoginPage(Model model) {
//		model.addAttribute("patients",new Patients());
//		return "login";
//		
//	}
//
//	
//	
//	@PostMapping("/loginform")
//	public String submitLoginForm(@ModelAttribute("patients") Patients patients) {
//		Patients Validpatients=patService.loginUser(patients.getEmail(), patients.getPassword());
//		if(Validpatients!= null)
//		{
//			return "";
//		}
//		return "";
//		/*@RequestParam("username") String myemail,
//		@RequestParam("password") String mypass,
//		Model model
//		) {
//		String page="login";
//		if(myemail.equals("admin") && mypass.equals("admin") ) {
//			page="Admin";
//		}else {
//			model.addAttribute("model_error","Email id and password didn't match");
//			page="login";
//		}
//		
//		return page;*/
//		
//	}
//	@GetMapping("/AddPatient")
//	public String AddPatient(Model model) {
//		model.addAttribute("patients",new Patients());
//		return "AddPatient";
//	}
//
//	@PostMapping("/regForm")
//	public String submitRegForm(@ModelAttribute("patients") Patients patients,Model model) {   //fetch user attribute
//		boolean status=patService.addPatService(patients);
//		
//		if(status) {
//			model.addAttribute("sucessMsg","User registered sucessfully");
//		}
//		else {
//			model.addAttribute("errorMsg","User not registered due to some error");
//		}
//		return "AddPatient";
//	}
//	
//}
//	
//


package in.sp.main.controllers;

import in.sp.main.entity.Patients;
import in.sp.main.service.PatService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
public class MainController {

    @Autowired
    private PatService patService;

    @GetMapping({"/", "/index"})
    public String openIndexPage(Model model, HttpSession session) {
        model.addAttribute("totalPatients", patService.getTotalPatientCount());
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

    // ADMIN PORTAL (Populates metrics & recent patients)
    @GetMapping("/Admin")
    public String openAdminPage(Model model, HttpSession session) {
        // Optional session check: redirect if not logged in
        if (session.getAttribute("loggedUser") == null) {
            // For convenience in testing, we allow demo browsing or redirect:
            // return "redirect:/login";
        }
        List<Patients> allPatients = patService.getAllPatients();
        model.addAttribute("patientList", allPatients);
        model.addAttribute("totalCount", patService.getTotalPatientCount());
        return "Admin";
    }

    // DOCTOR CLINICAL WORKSPACE
    @GetMapping("/DoctorDashboard")
    public String openDoctorDashboardPage() {
        return "DoctorDashboard";
    }

    // PATIENT DASHBOARD & CLINICAL PORTAL
    @GetMapping("/PatientDashboard")
    public String openPatientDashboardPage(Model model, HttpSession session) {
        Integer pid = (Integer) session.getAttribute("patientId");
        if (pid == null) {
            pid = 1; // Default to demo patient (Adarsh Mishra)
        }
        model.addAttribute("currentPatientId", pid);
        return "PatientDashboard";
    }

    // PATIENT LIST VIEW (Supplies real JPA entity data)
    @GetMapping("/PatientList")
    public String openPatientListPage(@RequestParam(value = "search", required = false) String search, Model model) {
        List<Patients> list = (search != null && !search.trim().isEmpty()) 
                ? patService.searchPatients(search) 
                : patService.getAllPatients();
        model.addAttribute("patientList", list);
        model.addAttribute("searchQuery", search);
        return "PatientList";
    }

    // LOGIN PAGE
    @GetMapping("/login")
    public String openLoginPage(Model model) {
        model.addAttribute("patients", new Patients());
        return "login";
    }

    // FIXED LOGIN HANDLER: Redirects to Admin/Dashboard on success, handles error feedback
    @PostMapping("/loginform")
    public String submitLoginForm(@ModelAttribute("patients") Patients patients,
                                  HttpSession session,
                                  Model model) {
        // Admin Master Override Check
        if ("admin@crm.org".equalsIgnoreCase(patients.getEmail()) && "admin123".equals(patients.getPassword())) {
            session.setAttribute("loggedUser", "Administrator");
            session.setAttribute("role", "ADMIN");
            return "redirect:/Admin";
        }

        // Database Patient Authentication
        Patients validPatient = patService.loginUser(patients.getEmail(), patients.getPassword());
        if (validPatient != null) {
            session.setAttribute("loggedUser", validPatient.getName());
            session.setAttribute("patientId", validPatient.getId());
            session.setAttribute("userEmail", validPatient.getEmail());
            return "redirect:/PatientDashboard";
        }

        // Authentication Failure: Set model error attribute and reload login view
        model.addAttribute("model_error", "Invalid email address or password. Please try again.");
        return "login";
    }

    // LOGOUT
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    // ADD PATIENT FORM
    @GetMapping("/AddPatient")
    public String openAddPatientPage(Model model) {
        model.addAttribute("patients", new Patients());
        return "AddPatient";
    }

    // REGISTRATION HANDLER: Captures errors & returns clear messages
    @PostMapping("/regForm")
    public String submitRegForm(@ModelAttribute("patients") Patients patients, Model model) {
        try {
            patService.registerPatient(patients);
            model.addAttribute("sucessMsg", "Patient registered successfully in database!");
            model.addAttribute("patients", new Patients()); // Reset form
        } catch (IllegalArgumentException ex) {
            model.addAttribute("errorMsg", ex.getMessage());
        } catch (Exception ex) {
            model.addAttribute("errorMsg", "Registration failed due to server error: " + ex.getMessage());
        }
        return "AddPatient";
    }
}
