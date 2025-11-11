import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF4F2EF),
        appBar: AppBar(
          title: const Text(
            'Fruto Típico Colombiano',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          backgroundColor: Colors.deepOrange,
          elevation: 3,
          centerTitle: true,
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            bool isMobile = constraints.maxWidth < 600;

            return Container(
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: isMobile
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _InfoSectionMobile()),
                        const SizedBox(width: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/images/Pulpa.jpg',
                            fit: BoxFit.cover,
                            height: 150,
                            width: 150,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _InfoSection()),
                        const SizedBox(width: 15),
                        Expanded(
                          flex: 2,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/Pulpa.jpg',
                              fit: BoxFit.cover,
                              height: 280,
                            ),
                          ),
                        ),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}

/* ---------- Versión escritorio / tablet ---------- */
class _InfoSection extends StatelessWidget {
  const _InfoSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Chontaduro',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Color(0xFFD35400),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'El chontaduro es un fruto tropical originario del Pacífico colombiano, '
          'muy popular por su sabor único y su alto valor nutritivo. '
          'Se consume cocido y acompañado con sal o miel, y es una fuente natural '
          'de energía, proteínas y vitaminas. Además, es considerado un alimento '
          'afrodisíaco y símbolo de la cultura del Chocó y el Valle del Cauca. '
          'Su pulpa es firme, de color anaranjado y tiene un sabor entre dulce y salado. '
          'Contiene vitaminas A, C, hierro, calcio y antioxidantes. '
          'Ideal para deportistas y personas que necesitan una fuente natural de energía.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.black87,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: const [
            Icon(Icons.star, color: Colors.orange, size: 20),
            Icon(Icons.star, color: Colors.orange, size: 20),
            Icon(Icons.star, color: Colors.orange, size: 20),
            Icon(Icons.star_half, color: Colors.orange, size: 20),
            Icon(Icons.star_border, color: Colors.orange, size: 20),
            SizedBox(width: 6),
            Text(
              '230 Reseñas',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            _InfoIcon(
                icon: Icons.local_florist,
                label: 'ORIGEN',
                value: 'Pacífico'),
            _InfoIcon(
                icon: Icons.schedule,
                label: 'TEMPORADA',
                value: '12 meses'),
            _InfoIcon(
                icon: Icons.energy_savings_leaf,
                label: 'ENERGÍA',
                value: '90 kcal'),
          ],
        ),
      ],
    );
  }
}

/* ---------- Versión móvil compacta ---------- */
class _InfoSectionMobile extends StatelessWidget {
  const _InfoSectionMobile();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Chontaduro',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Color(0xFFD35400),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Fruto tropical del Pacífico. Rico en energía, proteínas, vitaminas A, C, hierro y antioxidantes. '
          'Ideal para deportistas y quienes buscan energía natural.',
          style: TextStyle(fontSize: 11, height: 1.3),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Row(
          children: const [
            Icon(Icons.star, color: Colors.orange, size: 14),
            Icon(Icons.star, color: Colors.orange, size: 14),
            Icon(Icons.star, color: Colors.orange, size: 14),
            Icon(Icons.star_half, color: Colors.orange, size: 14),
            Icon(Icons.star_border, color: Colors.orange, size: 14),
            SizedBox(width: 4),
            Text('230', style: TextStyle(fontSize: 10)),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: const [
            InfoIconText(icon: Icons.local_florist, value: 'Pacífico'),
            SizedBox(width: 6),
            InfoIconText(icon: Icons.schedule, value: '12 meses'),
            SizedBox(width: 6),
            InfoIconText(icon: Icons.energy_savings_leaf, value: '90 kcal'),
          ],
        ),
      ],
    );
  }
}

/* ---------- Icono + texto compacto para móvil ---------- */
class InfoIconText extends StatelessWidget {
  final IconData icon;
  final String value;

  const InfoIconText({super.key, required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.deepOrange, size: 14),
        const SizedBox(width: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

/* ---------- Icono normal escritorio ---------- */
class _InfoIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoIcon({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.deepOrange.shade400, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black54,
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
        ),
      ],
    );
  }
}