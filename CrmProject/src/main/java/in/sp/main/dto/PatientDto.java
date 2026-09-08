package in.sp.main.dto;

import in.sp.main.entity.Patients;

public class PatientDto {
    private int id;
    private String name;
    private String disease;
    private String email;
    private String phoneno;
    private String gender;
    private Integer age;
    private String status;

    public static PatientDto fromEntity(Patients p) {
        if (p == null) return null;
        PatientDto dto = new PatientDto();
        dto.setId(p.getId());
        dto.setName(p.getName());
        dto.setDisease(p.getDisease());
        dto.setEmail(p.getEmail());
        dto.setPhoneno(p.getPhoneno());
        dto.setGender(p.getGender());
        dto.setAge(p.getAge());
        dto.setStatus(p.getStatus());
        return dto;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDisease() { return disease; }
    public void setDisease(String disease) { this.disease = disease; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhoneno() { return phoneno; }
    public void setPhoneno(String phoneno) { this.phoneno = phoneno; }
    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }
    public Integer getAge() { return age; }
    public void setAge(Integer age) { this.age = age; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
