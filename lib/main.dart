import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Outlook Calendar Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFCF1D8), // Rosa suave (fondo general)
        primaryColor: const Color(0xFFFCF1DB), // Beige claro (elementos principales)
        textTheme: const TextTheme(
          titleLarge: TextStyle(color: Color(0xFF4A4A3A), fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: Color(0xFF4A4A3A)),
        ),
      ),
      home: const OutlookCalendarPage(),
    );
  }
}


class OutlookCalendarPage extends StatefulWidget {
  const OutlookCalendarPage({super.key});


  @override
  State<OutlookCalendarPage> createState() => _OutlookCalendarPageState();
}


class _OutlookCalendarPageState extends State<OutlookCalendarPage> {
  DateTime selectedDate = DateTime.now();


  final List<String> daysAbbr = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
  final List<String> hours = List.generate(24, (index) => '${index.toString().padLeft(2, '0')}:00');
  final List<String> plannerDays = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie'];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Barra lateral izquierda
          Container(
            width: 220,
            color: const Color(0xFFF2CBBB), // Beige claro (sidebar)
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Selector Mes y Año
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_left, color: Color(0xFF4A4A3A)),
                      onPressed: () {
                        setState(() {
                          selectedDate = DateTime(selectedDate.year, selectedDate.month - 1);
                        });
                      },
                    ),
                    Text(
                      '${_monthName(selectedDate.month)} ${selectedDate.year}',
                      style: const TextStyle(
                        color: Color(0xFF4A4A3A),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_right, color: Color(0xFF4A4A3A)),
                      onPressed: () {
                        setState(() {
                          selectedDate = DateTime(selectedDate.year, selectedDate.month + 1);
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Mini calendario
                _buildMiniCalendar(),
              ],
            ),
          ),


          // Contenido principal
          Expanded(
            child: Column(
              children: [
                // Barra superior
                Container(
                  color: const Color(0xFFDEE2D9), // Rosa suave (header)
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_left, color: Color(0xFF4A4A3A)),
                        onPressed: () {
                          setState(() {
                            selectedDate = selectedDate.subtract(const Duration(days: 1));
                          });
                        },
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            _fullDateString(selectedDate),
                            style: const TextStyle(
                              color: Color(0xFF4A4A3A),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_right, color: Color(0xFF4A4A3A)),
                        onPressed: () {
                          setState(() {
                            selectedDate = selectedDate.add(const Duration(days: 1));
                          });
                        },
                      ),
                      const SizedBox(width: 20),
                      _buildLocationWeather(),
                      const SizedBox(width: 30),
                      Expanded(
                        flex: 3,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Buscar eventos...',
                            hintStyle: const TextStyle(color: Color(0xFF4A4A3A)),
                            fillColor: Colors.white,
                            filled: true,
                            prefixIcon: const Icon(Icons.search, color: Color(0xFF4A4A3A)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                          ),
                          style: const TextStyle(color: Color(0xFF4A4A3A)),
                        ),
                      ),
                    ],
                  ),
                ),


                // Planner calendario
                Expanded(
                  child: Row(
                    children: [
                      // Barra izquierda con horas
                      Container(
                        width: 60,
                        color: const Color(0xFFDEE2D9), // Gris muy claro (barra horas)
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: hours.length,
                          itemBuilder: (context, index) {
                            return Container(
                              height: 60,
                              alignment: Alignment.topCenter,
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                hours[index],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF4A4A3A),
                                ),
                              ),
                            );
                          },
                        ),
                      ),


                      // Planner días (Lun - Vie)
                      Expanded(
                        child: Column(
                          children: [
                            // Días arriba
                            Container(
                              height: 40,
                              color: const Color(0xFFFCF1DB), // Beige claro (barra días)
                              child: Row(
                                children: plannerDays.map((day) {
                                  return Expanded(
                                    child: Container(
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.white.withAlpha((0.7 * 255).round()),
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        day,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            // Espacio para tareas/eventos
                            Expanded(
                              child: Row(
                                children: plannerDays.map((_) {
                                  return Expanded(
                                    child: ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount: hours.length,
                                      itemBuilder: (context, index) {
                                        return Container(
                                          height: 60,
                                          decoration: BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                color: Colors.grey.withAlpha((0.3 * 255).round()),
                                                width: 0.5,
                                              ),
                                              right: BorderSide(
                                                color: Colors.grey.withAlpha((0.3 * 255).round()),
                                                width: 0.5,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  String _monthName(int month) {
    const months = [
      'Enero',
      'Febrero',
      'Marzo',
      'Abril',
      'Mayo',
      'Junio',
      'Julio',
      'Agosto',
      'Septiembre',
      'Octubre',
      'Noviembre',
      'Diciembre'
    ];
    return months[month - 1];
  }


  String _fullDateString(DateTime date) {
    const days = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'];
    return '${days[date.weekday - 1]}, ${date.day} ${_monthName(date.month)} ${date.year}';
  }


  Widget _buildMiniCalendar() {
    DateTime firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    int startWeekday = firstDayOfMonth.weekday;


    int daysInMonth = DateTime(selectedDate.year, selectedDate.month + 1, 0).day;


    List<Widget> dayLabels = daysAbbr
        .map((d) => Expanded(
              child: Center(
                child: Text(
                  d,
                  style: const TextStyle(color: Color(0xFF4A4A3A), fontWeight: FontWeight.bold),
                ),
              ),
            ))
        .toList();


    List<Widget> dayCells = [];


    for (int i = 1; i < startWeekday; i++) {
      dayCells.add(const Expanded(child: SizedBox()));
    }


    for (int i = 1; i <= daysInMonth; i++) {
      dayCells.add(Expanded(
        child: GestureDetector(
          onTap: () {
            setState(() {
              selectedDate = DateTime(selectedDate.year, selectedDate.month, i);
            });
          },
          child: Container(
            margin: const EdgeInsets.all(2),
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: i == selectedDate.day ? const Color(0xFFFCF1DB) : Colors.transparent, // beige claro para seleccionado
              borderRadius: BorderRadius.circular(6),
            ),
            alignment: Alignment.center,
            child: Text(
              '$i',
              style: TextStyle(
                color: i == selectedDate.day ? const Color(0xFF4A4A3A) : const Color(0xFF4A4A3A).withAlpha(180),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ));
      if ((i + startWeekday - 1) % 7 == 0) {
        dayCells.add(const SizedBox(height: 0));
      }
    }


    List<Widget> rows = [];
    rows.add(Row(children: dayLabels));
    int totalCells = dayCells.length;
    int cellsInRow = 7;
    for (int i = 0; i < totalCells;) {
      List<Widget> weekCells = [];
      for (int j = 0; j < cellsInRow && i < totalCells; j++, i++) {
        weekCells.add(dayCells[i]);
      }
      rows.add(Row(children: weekCells));
    }


    return Column(children: rows);
  }


  Widget _buildLocationWeather() {
    return Row(
      children: [
        const Icon(Icons.location_on, color: Color(0xFF4A4A3A)),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Ciudad Ejemplo', style: TextStyle(color: Color(0xFF4A4A3A), fontWeight: FontWeight.bold)),
            Text('Hoy: 24°C, Soleado', style: TextStyle(color: Color(0xFF4A4A3A), fontSize: 12)),
            Text('Mañana: 22°C, Parcial nublado', style: TextStyle(color: Color(0xFF4A4A3A), fontSize: 12)),
          ],
        ),
        const SizedBox(width: 10),
        TextButton(
          style: TextButton.styleFrom(
            backgroundColor: const Color(0xFFFCF1DB), // beige claro
            foregroundColor: const Color(0xFF4A4A3A),
          ),
          onPressed: () {
            setState(() {
              selectedDate = DateTime.now();
            });
          },
          child: const Text('HOY'),
        ),
      ],
    );
  }
}
