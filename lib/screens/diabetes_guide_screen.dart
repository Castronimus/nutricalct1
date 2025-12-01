import 'package:flutter/material.dart';

class DiabetesGuideScreen extends StatelessWidget {
  const DiabetesGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guía Diabetes"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle("¿Qué es la Diabetes Tipo 1?", Icons.info),
              _sectionText(
                "La diabetes tipo 1 es una condición autoinmune en la que el "
                "páncreas no produce insulina. Por eso la persona requiere "
                "insulina todos los días, varias veces al día.",
              ),

              _divider(),

              _sectionTitle(
                "¿Qué es el Ratio de Carbohidratos?",
                Icons.calculate,
              ),
              _sectionText(
                "El ratio indica cuántos gramos de carbohidratos cubre 1 unidad "
                "de insulina. Por ejemplo, si tu ratio es 10, significa que "
                "necesitas 1 unidad de insulina por cada 10g de carbohidratos.",
              ),

              _divider(),

              _sectionTitle("¿Qué es la Sensibilidad?", Icons.bolt),
              _sectionText(
                "La sensibilidad indica cuánto baja tu glicemia 1 unidad de "
                "insulina. Por ejemplo, si tu sensibilidad es 40, una unidad de "
                "insulina bajará tu glicemia aproximadamente 40 mg/dL.",
              ),

              _divider(),

              _sectionTitle(
                "Hipoglicemia (Baja de azúcar)",
                Icons.warning_amber,
              ),
              _sectionText(
                "Se considera hipoglicemia cuando tu glicemia está por debajo "
                "de 70 mg/dL.\n\n"
                "Tratamiento recomendado:\n"
                "- Consumir 15g de carbohidratos de acción rápida (jugos, azúcar, miel)\n"
                "- Esperar 15 minutos y volver a medir\n"
                "- Repetir si sigues bajo 70 mg/dL\n",
              ),

              _divider(),

              _sectionTitle("Hiperglicemia (Azúcar alta)", Icons.arrow_upward),
              _sectionText(
                "Se considera hiperglicemia cuando la glicemia supera 180 mg/dL.\n\n"
                "Recomendaciones:\n"
                "- Administrar una dosis correctiva de insulina\n"
                "- Beber agua\n"
                "- Medir cetonas si estás sobre 250 mg/dL\n"
                "- Consultar al equipo médico si se mantiene alta\n",
              ),

              _divider(),

              _sectionTitle("Reglas prácticas", Icons.lightbulb),
              _sectionText(
                "✔ Siempre mide antes de comer\n"
                "✔ Calcula tus carbs o usa apps como esta\n"
                "✔ Nunca tomes insulina sin revisar tu glicemia\n"
                "✔ Ten siempre carbohidratos rápidos contigo\n"
                "✔ Registra tus comidas para aprender tus patrones",
              ),

              _divider(),

              const SizedBox(height: 20),

              Center(
                child: Text(
                  "Esta guía es orientativa y no reemplaza a tu equipo médico.",
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _sectionText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Text(text, style: const TextStyle(fontSize: 15, height: 1.4)),
    );
  }

  Widget _divider() => const Padding(
    padding: EdgeInsets.symmetric(vertical: 16),
    child: Divider(),
  );
}
