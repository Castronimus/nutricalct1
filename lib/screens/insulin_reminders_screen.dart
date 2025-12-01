import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/insulin_reminders_dao.dart';
import 'package:nutricalct1/notifications/notification_service.dart';

class InsulinRemindersScreen extends StatefulWidget {
  const InsulinRemindersScreen({super.key});

  @override
  State<InsulinRemindersScreen> createState() => _InsulinRemindersScreenState();
}

class _InsulinRemindersScreenState extends State<InsulinRemindersScreen> {
  late final InsulinRemindersDao remindersDao;
  List<InsulinRemindersTable> _reminders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    remindersDao = InsulinRemindersDao(AppDatabase.instance);
    _loadReminders();
  }

  Future<void> _loadReminders() async {
    final data = await remindersDao.getAll();
    setState(() {
      _reminders = data;
      _loading = false;
    });

    // (Opcional) Reprogramar todos los activos al abrir la pantalla
    for (final r in data) {
      if (r.enabled) {
        await NotificationService.instance.scheduleDailyReminder(
          id: r.id,
          time: TimeOfDay(hour: r.hour, minute: r.minute),
          title: r.title,
          body: _buildBody(r.insulinType, r.dose),
        );
      }
    }
  }

  String _buildBody(String insulinType, double? dose) {
    final typeLabel = _insulinTypeLabel(insulinType);
    final dosePart = dose == null
        ? ''
        : ' Dosis sugerida: ${dose.toStringAsFixed(1)} u.';

    return '$typeLabel.$dosePart';
  }

  Future<void> _addReminder() async {
    final now = TimeOfDay.now();

    // 1) Elegir hora
    final pickedTime = await showTimePicker(context: context, initialTime: now);

    if (pickedTime == null) return;

    // 2) Elegir título, tipo de insulina y dosis en un diálogo
    String title = 'Dosis de insulina';
    String insulinType = 'rápida';
    double? dose;

    await showDialog(
      context: context,
      builder: (ctx) {
        final titleController = TextEditingController(text: title);
        final doseController = TextEditingController();

        return StatefulBuilder(
          builder: (ctx, setStateDialog) {
            return AlertDialog(
              title: const Text('Nuevo recordatorio'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Título del recordatorio',
                        hintText: 'Ej: Insulina basal noche',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Tipo de insulina',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    DropdownButtonFormField<String>(
                      value: insulinType,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'rápida',
                          child: Text('Rápida / ultra-rápida'),
                        ),
                        DropdownMenuItem(value: 'basal', child: Text('Basal')),
                        DropdownMenuItem(
                          value: 'corrección',
                          child: Text('Corrección'),
                        ),
                        DropdownMenuItem(value: 'otra', child: Text('Otra')),
                      ],
                      onChanged: (value) {
                        if (value == null) return;
                        setStateDialog(() {
                          insulinType = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: doseController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Dosis sugerida (opcional, en unidades)',
                        hintText: 'Ej: 10',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancelar'),
                ),
                TextButton(
                  onPressed: () {
                    final t = titleController.text.trim();
                    title = t.isEmpty ? 'Dosis de insulina' : t;

                    final dText = doseController.text.trim();
                    dose = dText.isEmpty
                        ? null
                        : double.tryParse(dText.replaceAll(',', '.'));

                    Navigator.pop(ctx);
                  },
                  child: const Text('Aceptar'),
                ),
              ],
            );
          },
        );
      },
    );

    if (title.isEmpty) return;

    // 3) Guardar en BD
    final id = await remindersDao.insert(
      title: title,
      hour: pickedTime.hour,
      minute: pickedTime.minute,
      insulinType: insulinType,
      dose: dose,
    );

    // 4) Programar notificación
    await NotificationService.instance.scheduleDailyReminder(
      id: id,
      time: pickedTime,
      title: title,
      body: _buildBody(insulinType, dose),
    );

    // 5) Recargar lista
    await _loadReminders();
  }

  Future<void> _toggleReminder(
    InsulinRemindersTable reminder,
    bool value,
  ) async {
    // Primero actualizar en BD
    await remindersDao.updateEnabled(id: reminder.id, enabled: value);

    if (value) {
      // Encendido -> programar
      await NotificationService.instance.scheduleDailyReminder(
        id: reminder.id,
        time: TimeOfDay(hour: reminder.hour, minute: reminder.minute),
        title: reminder.title,
        body: _buildBody(reminder.insulinType, reminder.dose),
      );
    } else {
      // Apagado -> cancelar
      await NotificationService.instance.cancelReminder(reminder.id);
    }

    await _loadReminders();
  }

  Future<void> _deleteReminder(InsulinRemindersTable reminder) async {
    // Cancelar notificación
    await NotificationService.instance.cancelReminder(reminder.id);

    // Borrar en BD
    await remindersDao.delete(reminder.id);

    await _loadReminders();
  }

  String _formatTime(int hour, int minute) {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return "$h:$m";
  }

  String _insulinTypeLabel(String insulinType) {
    switch (insulinType) {
      case 'rápida':
        return 'Insulina rápida/ultra-rápida';
      case 'basal':
        return 'Insulina basal';
      case 'corrección':
        return 'Dosis de corrección';
      default:
        return 'Otra insulina';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recordatorios de insulina'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active),
            tooltip: 'Probar notificación',
            onPressed: () async {
              await NotificationService.instance.showTestNotification();
            },
          ),
        ],
      ),

      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _reminders.isEmpty
          ? const Center(
              child: Text(
                'Aún no tienes recordatorios.\nPulsa el botón "+" para agregar uno.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _reminders.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, index) {
                final reminder = _reminders[index];

                final typeLabel = _insulinTypeLabel(reminder.insulinType);

                final doseText = reminder.dose == null
                    ? ''
                    : ' · Dosis sugerida: ${reminder.dose!.toStringAsFixed(1)} u';

                return ListTile(
                  leading: Icon(
                    Icons.alarm,
                    color: reminder.enabled ? Colors.blue : Colors.grey,
                  ),
                  title: Text(
                    reminder.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: reminder.enabled ? Colors.black : Colors.grey,
                    ),
                  ),
                  subtitle: Text(
                    "Hora: ${_formatTime(reminder.hour, reminder.minute)}\n"
                    "$typeLabel$doseText",
                  ),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Switch(
                        value: reminder.enabled,
                        onChanged: (value) => _toggleReminder(reminder, value),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteReminder(reminder),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addReminder,
        child: const Icon(Icons.add),
      ),
    );
  }
}
