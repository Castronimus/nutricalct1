import 'package:flutter/material.dart';
import 'package:nutricalct1/screens/emergency_settings_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:geolocator/geolocator.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  static const String emergencyNumber = '131'; 
  static const String defaultTrustedNumber = '56912345678';
  static const String trustedContactName = 'Contacto de confianza';

 
  // Llamada a emergencia
  Future<void> _callEmergency(BuildContext context) async {
    final uri = Uri(scheme: 'tel', path: emergencyNumber);

    if (await canLaunchUrl(uri)) {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir la app de teléfono.')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo iniciar la llamada de emergencia.'),
        ),
      );
    }
  }

 
  // Permisos + URL de ubicación
  Future<bool> _ensureLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  Future<String?> _getLocationUrl() async {
    final hasPermission = await _ensureLocationPermission();
    if (!hasPermission) return null;

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Link de Google Maps con lat/lon
    return 'https://www.google.com/maps?q=${position.latitude},${position.longitude}';
  }

  Future<String> _buildEmergencyMessage() async {
    const baseMessage =
        "¡URGENTE! Mi glicemia está muy baja y necesito ayuda. "
        "Por favor comunícate conmigo o verifica que estoy bien.";

    final locationUrl = await _getLocationUrl();

    if (locationUrl != null) {
      return "$baseMessage\nMi ubicación: $locationUrl";
    } else {
      return baseMessage;
    }
  }

  // Enviar SMS a un número que el usuario escribe
  Future<void> _sendSmsToNumber(BuildContext context, String rawNumber) async {
    final number = rawNumber.trim();
    if (number.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes ingresar un número para enviar el SMS.'),
        ),
      );
      return;
    }

    final rawMessage = await _buildEmergencyMessage();

    final uri = Uri(
      scheme: 'sms',
      path: number,
      queryParameters: <String, String>{'body': rawMessage},
    );

    if (await canLaunchUrl(uri)) {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir la app de mensajes.')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir la app de mensajes.')),
      );
    }
  }

  
  // Enviar mensaje por whatsapp a contacto o grupo
  Future<void> _sendWhatsAppToTarget(
    BuildContext context,
    String target,
  ) async {
    final cleaned = target.trim();
    if (cleaned.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes ingresar un número o link de WhatsApp.'),
        ),
      );
      return;
    }

    final text = await _buildEmergencyMessage();
    final encodedText = Uri.encodeComponent(text);

    String url;

    // Si empieza con http, asumimos que es un link (por ejemplo, grupo de WhatsApp)
    if (cleaned.startsWith('http')) {
      // Si es link de grupo, solo lo abrimos (el texto no se puede prellenar en ese caso)
      url = cleaned;
    } else {
      // Asumimos que es un número de teléfono
      // Limpia todo lo que no sea dígito
      final phone = cleaned.replaceAll(RegExp(r'\D'), '');

      // Formato wa.me: https://wa.me/<phone>?text=<mensaje_codificado>
      url = 'https://wa.me/$phone?text=$encodedText';
    }

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo abrir WhatsApp.')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir WhatsApp.')),
      );
    }
  }

  // Bottom sheet sólo para SMS (con guardado)
  Future<void> _showSmsSheet(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    // Leemos el último número guardado, o usamos el default si no hay
    final savedNumber =
        prefs.getString('emergency_sms') ?? defaultTrustedNumber;

    final smsController = TextEditingController(text: savedNumber);

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Enviar SMS a contacto',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                const Text(
                  'Número para SMS',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                TextField(
                  controller: smsController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    hintText: 'Ej: 56912345678',
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () async {
                    final number = smsController.text.trim();

                    if (number.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Debes ingresar un número para enviar el SMS.',
                          ),
                        ),
                      );
                      return;
                    }

                    // Guardamos el número para la próxima vez
                    await prefs.setString('emergency_sms', number);

                    Navigator.of(ctx).pop();
                    _sendSmsToNumber(context, number);
                  },
                  child: const Text('Enviar SMS a este número'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Bottom Sheet sólo para whatsapp (con guardado)
  Future<void> _showWhatsAppSheet(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    // Leemos el último target guardado (número o link)
    final savedWa = prefs.getString('emergency_wa') ?? '';

    final waController = TextEditingController(text: savedWa);

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Enviar mensaje por WhatsApp',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                const Text(
                  'Número o link de grupo de WhatsApp',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                TextField(
                  controller: waController,
                  decoration: const InputDecoration(
                    hintText:
                        'Ej: 56912345678 o https://chat.whatsapp.com/XXXX',
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () async {
                    final target = waController.text.trim();

                    if (target.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Debes ingresar un número o un link de WhatsApp.',
                          ),
                        ),
                      );
                      return;
                    }

                    await prefs.setString('emergency_wa', target);

                    Navigator.of(ctx).pop();
                    _sendWhatsAppToTarget(context, target);
                  },
                  child: const Text('Abrir WhatsApp con este contacto/grupo'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EmergencySettingsScreen(),
                ),
              );
            },
          ),
        ],
        title: const Text('Emergencia'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              const Text(
                '🚨 Botón de emergencia',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Usa esta pantalla solo si te sientes mal, tienes una hipoglicemia '
                'o piensas que necesitas ayuda inmediata.\n\n'
                'Esta app NO reemplaza las indicaciones de tu equipo médico ni a los '
                'servicios de urgencia.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Botón llamada de emergencia
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () => _callEmergency(context),
                child: Text('Llamar a emergencias ($emergencyNumber)'),
              ),

              const SizedBox(height: 16),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.orange, width: 1.5),
                  foregroundColor: Colors.orange,
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  final savedSms = prefs.getString('emergency_sms');

        
                  if (savedSms == null || savedSms.isEmpty) {
                    _showSmsSheet(context);
                    return;
                  }

                  // Si hay número guardado → enviar directo
                  _sendSmsToNumber(context, savedSms);
                },

                child: const Text('Enviar SMS a contacto de confianza'),
              ),

              const SizedBox(height: 8),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.green, width: 1.5),
                  foregroundColor: Colors.green,
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  final savedWa = prefs.getString('emergency_wa');

  
                  if (savedWa == null || savedWa.isEmpty) {
                    _showWhatsAppSheet(context);
                    return;
                  }

                  // Si hay número o link guardado → enviar directo
                  _sendWhatsAppToTarget(context, savedWa);
                },

                child: const Text('Enviar WhatsApp a contacto de confianza'),
              ),

              const SizedBox(height: 8),

        
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const HelpNoticeScreen()),
                  );
                },
                child: const Text('Aviso de ayuda'),
              ),

              const SizedBox(height: 32),

              const SizedBox(height: 32),

              const Text(
                'Recomendaciones generales ante hipoglicemia leve-moderada:\n'
                '• Si puedes tragar, toma 15 g de carbohidratos de acción rápida '
                '(jugo, bebida azucarada, tabletas de glucosa).\n'
                '• Revisa tu glicemia nuevamente en 15 minutos.\n'
                '• Si no mejora o empeora, busca ayuda médica.',
                style: TextStyle(fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HelpNoticeScreen extends StatelessWidget {
  const HelpNoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade50,
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text('Cómo ayudar en una emergencia'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Encabezado de alerta
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red, width: 2),
                ),
                child: Column(
                  children: const [
                    Text(
                      '🚨 ATENCIÓN: LA PERSONA NECESITA AYUDA',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.red,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Sigue estas indicaciones paso a paso. '
                      'Esta pantalla está pensada para familiares, amigos o personas cercanas.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                '1️⃣ Mantén la calma y evalúa rápidamente',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                '• Respira profundo y mantén la calma.\n'
                '• Pregunta a la persona cómo se siente.\n'
                '• Verifica si está consciente, responde preguntas y puede hablar.',
              ),

              const SizedBox(height: 16),

              const Text(
                '2️⃣ Si está consciente y puede tragar',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                '• Ofrécele algo con azúcar de acción rápida (según indicaciones de su equipo médico):\n'
                '   - Jugo azucarado\n'
                '   - Bebida azucarada (NO light)\n'
                '   - Tabletas de glucosa\n'
                '• No le des comidas pesadas inmediatamente.\n'
                '• Quédate acompañando a la persona.',
              ),

              const SizedBox(height: 16),

              const Text(
                '3️⃣ Lo que NO debes hacer',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '⛔ NO le des insulina.\n'
                '⛔ NO le des medicamentos que no conozcas.\n'
                '⛔ NO lo dejes solo si se siente muy mal.\n'
                '⛔ NO le des líquidos si está muy somnoliento o no puede tragar bien.',
              ),

              const SizedBox(height: 16),

              const Text(
                '4️⃣ Cuándo llamar a emergencias',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Llama de inmediato al servicio de urgencias '
                '(${EmergencyScreen.emergencyNumber} en Chile) si:',
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 6),
              const Text(
                '• La persona está confundida, muy somnolienta o se desmaya.\n'
                '• No puedes medir su glicemia pero se ve muy mal.\n'
                '• Vomita repetidamente.\n'
                '• Los síntomas no mejoran o empeoran a pesar de haber dado azúcar.',
              ),

              const SizedBox(height: 16),

              const Text(
                '5️⃣ Contacta a su familia o persona de confianza',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                '• Si conoces a su mamá, papá, tutor o pareja, avísales de inmediato.\n'
                '• Si la app ya envió un mensaje de emergencia, indica que tú estás con la persona.',
              ),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.yellow.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.orange.shade700),
                ),
                child: const Text(
                  '⚠ Este contenido es solo una guía general y NO reemplaza las indicaciones '
                  'del equipo médico ni de los servicios de urgencia.\n\n'
                  'Ante la duda, siempre es mejor llamar a emergencias.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
