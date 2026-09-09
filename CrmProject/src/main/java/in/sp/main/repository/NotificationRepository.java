package in.sp.main.repository;

import in.sp.main.entity.Notification;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface NotificationRepository extends JpaRepository<Notification, Integer> {

    List<Notification> findByRecipientTypeAndRecipientIdOrderByCreatedAtDesc(String recipientType, int recipientId);

    long countByRecipientTypeAndRecipientIdAndIsReadFalse(String recipientType, int recipientId);
}
