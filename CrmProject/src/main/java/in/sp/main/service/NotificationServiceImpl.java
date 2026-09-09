package in.sp.main.service;

import in.sp.main.entity.Notification;
import in.sp.main.exception.ResourceNotFoundException;
import in.sp.main.repository.NotificationRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class NotificationServiceImpl implements NotificationService {

    private static final Logger log = LoggerFactory.getLogger(NotificationServiceImpl.class);

    @Autowired
    private NotificationRepository notificationRepository;

    @Override
    public Notification sendNotification(String recipientType, int recipientId, String title, String message, String type) {
        // Multi-channel dispatch simulation (SMS / Email gateway logging)
        log.info("[MULTI-CHANNEL NOTIFICATION DISPATCH] To {} (ID: {}): [{}] - {}", recipientType, recipientId, title, message);
        
        Notification notification = new Notification(recipientType, recipientId, title, message, type);
        return notificationRepository.save(notification);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Notification> getNotifications(String recipientType, int recipientId) {
        return notificationRepository.findByRecipientTypeAndRecipientIdOrderByCreatedAtDesc(recipientType, recipientId);
    }

    @Override
    @Transactional(readOnly = true)
    public long getUnreadCount(String recipientType, int recipientId) {
        return notificationRepository.countByRecipientTypeAndRecipientIdAndIsReadFalse(recipientType, recipientId);
    }

    @Override
    public Notification markAsRead(int notificationId) {
        Notification notification = notificationRepository.findById(notificationId)
                .orElseThrow(() -> new ResourceNotFoundException("Notification not found with ID: " + notificationId));
        notification.setRead(true);
        return notificationRepository.save(notification);
    }
}
