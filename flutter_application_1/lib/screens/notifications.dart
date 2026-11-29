import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../services/dummy_session_service.dart';
import '../repositories/notification_repository.dart';
import '../models/notification_item.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  final NotificationRepository repository =
      NotificationRepository();

  final int userId = 1;

  List<NotificationItem> notifications = [];
  bool isLoading = true;
  bool isCreating = false;

  @override
  void initState() {
    super.initState();
    loadNotifications();
  }

  // CARGAR NOTIFICACIONES
  Future<void> loadNotifications() async {
    try {
      final result = await repository.getNotifications(userId);

      if (!mounted) return;

      setState(() {
        notifications = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al cargar notificaciones: $e'),
        ),
      );
    }
  }

  // CREAR NOTIFICACION DE PRUEBA
  Future<void> createTestNotification() async {
    if (isCreating) return;

    setState(() {
      isCreating = true;
    });

    try {
      final notification = NotificationItem(
        title: 'Meta de ahorro',
        message: '¡Estás cerca de alcanzar tu meta de ahorro!',
        type: 'ahorro',
        date: DateTime.now(),
        isRead: false,
        userId: userId,
      );

      await repository.createNotification(notification);

      await loadNotifications();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notificación de prueba creada correctamente.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al crear notificación: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isCreating = false;
        });
      }
    }
  }

  // MARCAR COMO LEIDA
  Future<void> markAsRead(int id) async {
    try {
      await repository.markAsRead(id);
      await loadNotifications();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // ELIMINAR NOTIFICACION
  Future<void> deleteNotification(int id) async {
    try {
      await repository.deleteNotification(id);
      await loadNotifications();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // ICONO SEGUN EL TIPO
  IconData getNotificationIcon(String type) {
    switch (type.toLowerCase()) {
      case 'ahorro':
        return Icons.savings_outlined;
      case 'gasto':
        return Icons.account_balance_wallet_outlined;
      case 'pago':
        return Icons.payment_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: AppDrawer(
        sessionService: DummySessionService(),
      ),
      body: Builder(
        builder: (context) => Column(
          children: [
            AppHeader(
              onMenuPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Text(
                        'Notificaciones',
                        style: AppTextStyles.bold.copyWith(
                          fontSize: 24,
                          color: AppColors.titleText,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Mantente al tanto de tu actividad financiera',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 15),

                    // BOTON TEMPORAL DE PRUEBA
                    ElevatedButton.icon(
                      onPressed: isCreating
                          ? null
                          : createTestNotification,
                      icon: const Icon(Icons.add_alert),
                      label: Text(
                        isCreating
                            ? 'Creando...'
                            : 'Crear notificación de prueba',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.principal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Expanded(
                      child: isLoading
                          ? const Center(
                              child: CircularProgressIndicator(),
                            )
                          : notifications.isEmpty
                              ? const Center(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.notifications_none,
                                        size: 65,
                                        color: Colors.grey,
                                      ),
                                      SizedBox(height: 12),
                                      Text(
                                        'No tienes notificaciones',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: notifications.length,
                                  itemBuilder: (context, index) {
                                    final notification =
                                        notifications[index];

                                    return Card(
                                      color: notification.isRead
                                          ? AppColors.secondaryContainer
                                          : Colors.white,
                                      margin: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: ListTile(
                                        leading: CircleAvatar(
                                          backgroundColor:
                                              AppColors.principalContainer,
                                          child: Icon(
                                            getNotificationIcon(
                                              notification.type,
                                            ),
                                            color: AppColors.principal,
                                          ),
                                        ),
                                        title: Text(
                                          notification.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(height: 5),
                                            Text(notification.message),
                                            const SizedBox(height: 5),
                                            Text(
                                              notification.date
                                                  .toLocal()
                                                  .toString()
                                                  .substring(0, 16),
                                              style: const TextStyle(
                                                fontSize: 11,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                        trailing:
                                            PopupMenuButton<String>(
                                          onSelected: (value) {
                                            if (notification.id == null) {
                                              return;
                                            }

                                            if (value == 'read') {
                                              markAsRead(
                                                notification.id!,
                                              );
                                            } else if (value == 'delete') {
                                              deleteNotification(
                                                notification.id!,
                                              );
                                            }
                                          },
                                          itemBuilder: (context) => [
                                            if (!notification.isRead)
                                              const PopupMenuItem(
                                                value: 'read',
                                                child: Text(
                                                  'Marcar como leída',
                                                ),
                                              ),
                                            const PopupMenuItem(
                                              value: 'delete',
                                              child: Text('Eliminar'),
                                            ),
                                          ],
                                        ),
                                        onTap: () {
                                          if (!notification.isRead &&
                                              notification.id != null) {
                                            markAsRead(
                                              notification.id!,
                                            );
                                          }
                                        },
                                      ),
                                    );
                                  },
                                ),
                    ),

                    if (notifications.any((item) => !item.isRead))
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () async {
                            try {
                              await repository.markAllAsRead(userId);
                              await loadNotifications();
                            } catch (e) {
                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Error: $e'),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'Marcar todas como leídas',
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const AppFooter(),
          ],
        ),
      ),
    );
  }
}
