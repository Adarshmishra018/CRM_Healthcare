package in.sp.main.service;

import in.sp.main.entity.Payment;
import java.util.List;
import java.util.Map;

public interface PaymentService {

    Map<String, Object> createRazorpayOrder(int appointmentId, double amount);

    boolean verifyPaymentSignature(String orderId, String paymentId, String signature);

    Payment recordPayment(int appointmentId, int patientId, String patientName, int doctorId, String doctorName,
                          String orderId, String paymentId, String signature, double amount, String method);

    List<Payment> getPatientPayments(int patientId);

    List<Payment> getDoctorPayments(int doctorId);
}
