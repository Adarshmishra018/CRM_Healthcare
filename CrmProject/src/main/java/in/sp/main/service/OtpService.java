package in.sp.main.service;

public interface OtpService {

    String generateAndSendOtp(String destination);

    boolean verifyOtp(String destination, String otp);
}
