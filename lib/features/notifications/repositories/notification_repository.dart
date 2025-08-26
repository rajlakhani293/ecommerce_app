import '../models/notifications_type.dart';

class NotificationRepository {
  List<NotificationItem> getNotifications() {
    return const [
      NotificationItem(
        title: 'Order Confirmed',
        message:
            'Your order #123456 has been confirmed and is being processed.',
        time: '2 minutes ago',
        type: NotificationType.order,
        isRead: true,
      ),
      NotificationItem(
        title: 'Special Offer',
        message: 'Hurry! Flat 50% off on selected items. Limited time offer!',
        time: '10 minutes ago',
        type: NotificationType.promo,
     
      ),
      NotificationItem(
        title: 'Out for Delivery',
        message:
            'Your order #123457 is out for delivery and will reach you soon.',
        time: '30 minutes ago',
        type: NotificationType.delivery,
        isRead: true,
      ),
      NotificationItem(
        title: 'Payment Received',
        message:
            'Payment received for order #123458. Thank you for shopping with us!',
        time: '1 hour ago',
        type: NotificationType.payment,
        isRead: true,
      ),
    ];
  }
}
