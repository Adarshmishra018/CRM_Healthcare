package in.sp.main.service;

import in.sp.main.entity.Notification;
import java.util.List;

public interface NotificationService {

    Notification sendNotification(String recipientType, int recipientId, String title, String message, String type);

    List<Notification> getNotifications(String recipientType, int recipientId);

    long getUnreadCount(String recipientType, int recipientId);

    Notification markAsRead(int notificationId);
}
