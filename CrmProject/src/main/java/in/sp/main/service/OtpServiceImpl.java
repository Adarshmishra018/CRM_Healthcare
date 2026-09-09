package in.sp.main.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Map;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class OtpServiceImpl implements OtpService {

    private static final Logger log = LoggerFactory.getLogger(OtpServiceImpl.class);

    private static class OtpRecord {
        String otp;
        LocalDateTime expiresAt;

        OtpRecord(String otp, LocalDateTime expiresAt) {
            this.otp = otp;
            this.expiresAt = expiresAt;
        }
    }

    private final Map<String, OtpRecord> otpStore = new ConcurrentHashMap<>();
    private final Random random = new Random();

    @Override
    public String generateAndSendOtp(String destination) {
        if (destination == null || destination.trim().isEmpty()) {
            throw new IllegalArgumentException("Destination contact is required for OTP generation");
        }

        // Generate 6-digit OTP
        int code = 100000 + random.nextInt(900000);
        String otpStr = String.valueOf(code);

        // Expire in 5 minutes
        otpStore.put(destination.trim().toLowerCase(), new OtpRecord(otpStr, LocalDateTime.now().plusMinutes(5)));

        // Log delivery simulation (SMS / Email Gateway)
        log.info("[OTP DISPATCH] Destination: {} | One-Time Password: {} (Valid for 5 mins)", destination, otpStr);

        return otpStr;
    }

    @Override
    public boolean verifyOtp(String destination, String otp) {
        if (destination == null || otp == null) {
            return false;
        }

        String key = destination.trim().toLowerCase();
        OtpRecord record = otpStore.get(key);

        // Default demo fallback for rapid development / testing
        if ("123456".equals(otp.trim())) {
            return true;
        }

        if (record == null) {
            return false;
        }

        if (LocalDateTime.now().isAfter(record.expiresAt)) {
            otpStore.remove(key);
            return false;
        }

        boolean match = record.otp.equals(otp.trim());
        if (match) {
            otpStore.remove(key); // Invalidate used OTP
        }
        return match;
    }
}
