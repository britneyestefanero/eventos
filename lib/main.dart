import 'package:flutter/material.dart';

void main() {
  runApp(const EventosApp());
}

const Color morado = Color(0xFF8052A0);
const Color rosa = Color(0xFFE88BB5);
const Color fondo = Color(0xFFFFF7FB);
const Color lila = Color(0xFFF1E4F7);
const Color texto = Color(0xFF382B40);

class EventosApp extends StatelessWidget {
  const EventosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EVENTOS',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: fondo,
        colorScheme: ColorScheme.fromSeed(seedColor: morado),
        appBarTheme: const AppBarTheme(
          backgroundColor: fondo,
          foregroundColor: texto,
          elevation: 0,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// ================= LOGIN =================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final correo = TextEditingController();
  final clave = TextEditingController();
  bool ocultar = true;

  @override
  void dispose() {
    correo.dispose();
    clave.dispose();
    super.dispose();
  }

  void ingresar() {
    if (correo.text.trim().isEmpty || clave.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa todos los campos')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const PrincipalPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFE2EF), Color(0xFFF0E3F8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const Icon(Icons.celebration, size: 75, color: morado),
                  const SizedBox(height: 12),
                  const Text(
                    'EVENTOS',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      color: texto,
                      letterSpacing: 3,
                    ),
                  ),
                  const Text(
                    'Momentos únicos, recuerdos inolvidables',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: morado),
                  ),
                  const SizedBox(height: 30),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1511795409834-ef04bbd61622',
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 190,
                        color: lila,
                        child: const Icon(
                          Icons.celebration,
                          size: 70,
                          color: morado,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    '¡Bienvenida!',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: texto,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: correo,
                    keyboardType: TextInputType.emailAddress,
                    decoration: decoracion(
                      'Correo electrónico',
                      Icons.email_outlined,
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: clave,
                    obscureText: ocultar,
                    decoration: decoracion('Contraseña', Icons.lock_outline)
                        .copyWith(
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() => ocultar = !ocultar);
                            },
                            icon: Icon(
                              ocultar ? Icons.visibility : Icons.visibility_off,
                            ),
                          ),
                        ),
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: ingresar,
                      style: FilledButton.styleFrom(
                        backgroundColor: morado,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'INICIAR SESIÓN',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Organiza aquí tus mejores celebraciones',
                    style: TextStyle(color: morado),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================= NAVEGACIÓN PRINCIPAL =================

class PrincipalPage extends StatefulWidget {
  const PrincipalPage({super.key});

  @override
  State<PrincipalPage> createState() => _PrincipalPageState();
}

class _PrincipalPageState extends State<PrincipalPage> {
  int pagina = 0;

  final List<Map<String, String>> eventos = [];
  final List<Map<String, String>> reservas = [];

  @override
  Widget build(BuildContext context) {
    final pantallas = [
      InicioPage(irPagina: (i) => setState(() => pagina = i)),
      EventosPage(eventos: eventos, agregar: agregarEvento),
      const ServiciosPage(),
      const GaleriaPage(),
      ReservasPage(reservas: reservas, agregar: agregarReserva),
      const PerfilPage(),
    ];

    return Scaffold(
      body: IndexedStack(index: pagina, children: pantallas),
      bottomNavigationBar: NavigationBar(
        selectedIndex: pagina,
        onDestinationSelected: (i) {
          setState(() => pagina = i);
        },
        backgroundColor: Colors.white,
        indicatorColor: lila,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_outlined),
            selectedIcon: Icon(Icons.event),
            label: 'Eventos',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'Servicios',
          ),
          NavigationDestination(
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library),
            label: 'Galería',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Reservas',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }

  void agregarEvento(Map<String, String> evento) {
    setState(() => eventos.add(evento));
  }

  void agregarReserva(Map<String, String> reserva) {
    setState(() => reservas.add(reserva));
  }
}

// ================= DISEÑO DE CAMPOS =================

InputDecoration decoracion(String titulo, IconData icono) {
  return InputDecoration(
    hintText: titulo,
    prefixIcon: Icon(icono, color: morado),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide.none,
    ),
  );
}

Widget encabezado(String titulo, String subtitulo) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            color: texto,
          ),
        ),
        const SizedBox(height: 5),
        Text(subtitulo, style: const TextStyle(color: Colors.black54)),
      ],
    ),
  );
}
// ================= INICIO =================

class InicioPage extends StatelessWidget {
  final ValueChanged<int> irPagina;

  const InicioPage({super.key, required this.irPagina});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: lila,
                child: Icon(Icons.celebration, color: morado),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('¡Hola, bienvenida!'),
                    Text(
                      'Organiza tu evento',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: texto,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none, color: morado),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [morado, rosa]),
              borderRadius: BorderRadius.circular(23),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'EVENTOS ESPECIALES',
                  style: TextStyle(color: Colors.white70, letterSpacing: 2),
                ),
                SizedBox(height: 10),
                Text(
                  '¡Celebra tus mejores momentos!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Encuentra todo lo que necesitas para tu celebración.',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          TextField(
            decoration: decoracion('Buscar un evento...', Icons.search),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Categorías',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: texto,
                ),
              ),
              TextButton(
                onPressed: () => irPagina(1),
                child: const Text('Ver más'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 105,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                Categoria(icono: Icons.cake, nombre: 'Cumpleaños'),
                Categoria(icono: Icons.favorite, nombre: 'Matrimonios'),
                Categoria(icono: Icons.star, nombre: 'Quinceaños'),
                Categoria(icono: Icons.child_friendly, nombre: 'Baby shower'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Eventos destacados',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: texto,
            ),
          ),
          const SizedBox(height: 13),
          SizedBox(
            height: 195,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                TarjetaFoto(
                  titulo: 'Celebraciones',
                  foto: 'https://images.unsplash.com/photo-1511795409834-ef04bbd61622',
                ),
                TarjetaFoto(
                  titulo: 'Decoraciones',
                  foto: 'https://images.unsplash.com/photo-1519741497674-611481863552',
                ),
                TarjetaFoto(
                  titulo: 'Fiestas',
                  foto: 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3',
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 50,
            child: FilledButton.icon(
              onPressed: () => irPagina(4),
              icon: const Icon(Icons.calendar_month),
              label: const Text('Realizar una reserva'),
              style: FilledButton.styleFrom(backgroundColor: morado),
            ),
          ),
        ],
      ),
    );
  }
}

class Categoria extends StatelessWidget {
  final IconData icono;
  final String nombre;

  const Categoria({super.key, required this.icono, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: lila,
            child: Icon(icono, color: morado),
          ),
          const SizedBox(height: 8),
          Text(
            nombre,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class TarjetaFoto extends StatelessWidget {
  final String titulo;
  final String foto;

  const TarjetaFoto({super.key, required this.titulo, required this.foto});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 235,
      margin: const EdgeInsets.only(right: 13),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ImagenEvento(url: foto),
            Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                color: Colors.black45,
                child: Text(
                  titulo,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= EVENTOS =================

class EventosPage extends StatelessWidget {
  final List<Map<String, String>> eventos;
  final ValueChanged<Map<String, String>> agregar;

  const EventosPage({super.key, required this.eventos, required this.agregar});

  Future<void> nuevoEvento(BuildContext context) async {
    final formulario = GlobalKey<FormState>();
    String nombre = '';
    String fecha = '';
    String descripcion = '';

    final resultado = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Registrar evento'),
          content: Form(
            key: formulario,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    decoration: decoracion('Nombre del evento', Icons.event),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Escribe el nombre'
                        : null,
                    onSaved: (v) => nombre = v!.trim(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    decoration: decoracion(
                      'Fecha del evento',
                      Icons.calendar_month,
                    ),
                    onSaved: (v) => fecha = v!.trim(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    maxLines: 3,
                    decoration: decoracion(
                      'Descripción',
                      Icons.description_outlined,
                    ),
                    onSaved: (v) => descripcion = v!.trim(),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                if (!formulario.currentState!.validate()) return;
                formulario.currentState!.save();

                Navigator.pop(dialogContext, {
                  'nombre': nombre,
                  'fecha': fecha,
                  'descripcion': descripcion,
                });
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );

    if (resultado != null) {
      agregar(resultado);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          encabezado('Mis eventos', 'Administra y registra tus celebraciones.'),
          SizedBox(
            height: 50,
            child: FilledButton.icon(
              onPressed: () => nuevoEvento(context),
              icon: const Icon(Icons.add),
              label: const Text('Agregar nuevo evento'),
              style: FilledButton.styleFrom(backgroundColor: morado),
            ),
          ),
          const SizedBox(height: 20),
          if (eventos.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(35),
                child: Column(
                  children: [
                    Icon(Icons.event_note, size: 65, color: rosa),
                    SizedBox(height: 12),
                    Text('Todavía no tienes eventos registrados.'),
                  ],
                ),
              ),
            ),
          for (final evento in eventos)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: lila,
                  child: Icon(Icons.celebration, color: morado),
                ),
                title: Text(evento['nombre'] ?? ''),
                subtitle: Text(
                  '${evento['fecha'] ?? ''}\n${evento['descripcion'] ?? ''}',
                ),
                isThreeLine: true,
              ),
            ),
        ],
      ),
    );
  }
}
// ================= SERVICIOS =================

class ServiciosPage extends StatelessWidget {
  const ServiciosPage({super.key});

  final List<Map<String, String>> servicios = const [
    {
      'nombre': 'Cumpleaños',
      'descripcion': 'Decoración y organización de cumpleaños.',
      'foto': 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3',
    },
    {
      'nombre': 'Matrimonios',
      'descripcion': 'Celebra una unión inolvidable.',
      'foto': 'https://images.unsplash.com/photo-1519741497674-611481863552',
    },
    {
      'nombre': 'Quinceañeros',
      'descripcion': 'Una celebración llena de magia.',
      'foto': 'https://images.unsplash.com/photo-1511795409834-ef04bbd61622',
    },
    {
      'nombre': 'Baby shower',
      'descripcion': 'Organiza una bienvenida especial.',
      'foto': 'https://images.unsplash.com/photo-1513151233558-d860c5398176',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          encabezado(
            'Nuestros servicios',
            'Encuentra el servicio ideal para tu celebración.',
          ),
          for (final servicio in servicios)
            Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 18),
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 165,
                    width: double.infinity,
                    child: ImagenEvento(url: servicio['foto']!),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          servicio['nombre']!,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: texto,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(servicio['descripcion']!),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: morado,
                            ),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: Text(servicio['nombre']!),
                                  content: Text(servicio['descripcion']!),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx),
                                      child: const Text('Cerrar'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Text('Ver detalles'),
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
}

// ================= GALERÍA =================

class GaleriaPage extends StatelessWidget {
  const GaleriaPage({super.key});

  final List<Map<String, String>> fotos = const [
    {
      'nombre': 'Decoración elegante',
      'foto': 'https://images.unsplash.com/photo-1519741497674-611481863552',
    },
    {
      'nombre': 'Celebración especial',
      'foto': 'https://images.unsplash.com/photo-1511795409834-ef04bbd61622',
    },
    {
      'nombre': 'Mesa decorada',
      'foto': 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3',
    },
    {
      'nombre': 'Fiesta de cumpleaños',
      'foto': 'https://images.unsplash.com/photo-1530103862676-de8c9deader',
    },
    {
      'nombre': 'Flores y detalles',
      'foto': 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30',
    },
    {
      'nombre': 'Momentos inolvidables',
      'foto': 'https://images.unsplash.com/photo-1507504031003-b417219a0e6',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          encabezado(
            'Nuestra galería',
            'Inspírate con nuestras celebraciones.',
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: fotos.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (context, index) {
              final foto = fotos[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FotoDetallePage(
                        nombre: foto['nombre']!,
                        url: foto['foto']!,
                      ),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ImagenEvento(url: foto['foto']!),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          color: Colors.black45,
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            foto['nombre']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class FotoDetallePage extends StatelessWidget {
  final String nombre;
  final String url;

  const FotoDetallePage({super.key, required this.nombre, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fotografía')),
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: ImagenEvento(url: url),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              nombre,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: texto,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= RESERVAS =================

class ReservasPage extends StatelessWidget {
  final List<Map<String, String>> reservas;
  final ValueChanged<Map<String, String>> agregar;

  const ReservasPage({
    super.key,
    required this.reservas,
    required this.agregar,
  });

  Future<void> nuevaReserva(BuildContext context) async {
    final formulario = GlobalKey<FormState>();

    String nombre = '';
    String servicio = '';
    String fecha = '';
    String hora = '';
    String personas = '';

    final resultado = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Nueva reserva'),
          content: Form(
            key: formulario,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    decoration: decoracion(
                      'Nombre del cliente',
                      Icons.person_outline,
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Escribe el nombre'
                        : null,
                    onSaved: (v) => nombre = v!.trim(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    decoration: decoracion('Tipo de evento', Icons.celebration),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Escribe el evento'
                        : null,
                    onSaved: (v) => servicio = v!.trim(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    decoration: decoracion(
                      'Fecha (DD/MM/AAAA)',
                      Icons.calendar_month,
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Escribe la fecha'
                        : null,
                    onSaved: (v) => fecha = v!.trim(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    decoration: decoracion('Hora', Icons.access_time),
                    onSaved: (v) => hora = v!.trim(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    decoration: decoracion(
                      'Número de invitados',
                      Icons.people_outline,
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Escribe la cantidad'
                        : null,
                    onSaved: (v) => personas = v!.trim(),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                if (!formulario.currentState!.validate()) return;

                formulario.currentState!.save();

                Navigator.pop(dialogContext, {
                  'nombre': nombre,
                  'servicio': servicio,
                  'fecha': fecha,
                  'hora': hora,
                  'personas': personas,
                });
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );

    if (resultado != null) {
      agregar(resultado);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          encabezado(
            'Mis reservas',
            'Organiza las fechas de tus celebraciones.',
          ),
          SizedBox(
            height: 50,
            child: FilledButton.icon(
              onPressed: () => nuevaReserva(context),
              icon: const Icon(Icons.add),
              label: const Text('Nueva reserva'),
              style: FilledButton.styleFrom(backgroundColor: morado),
            ),
          ),
          const SizedBox(height: 20),
          if (reservas.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  children: [
                    Icon(Icons.calendar_month, size: 65, color: rosa),
                    SizedBox(height: 10),
                    Text('Todavía no tienes reservas.'),
                  ],
                ),
              ),
            ),
          for (final reserva in reservas)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: lila,
                  child: Icon(Icons.event_available, color: morado),
                ),
                title: Text(reserva['servicio'] ?? ''),
                subtitle: Text(
                  'Cliente: ${reserva['nombre']}\n'
                  'Fecha: ${reserva['fecha']}\n'
                  'Hora: ${reserva['hora']}\n'
                  'Invitados: ${reserva['personas']}',
                ),
                isThreeLine: true,
              ),
            ),
        ],
      ),
    );
  }
}

// ================= PERFIL =================

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          encabezado('Mi perfil', 'Administra tu información personal.'),
          const SizedBox(height: 15),
          const Center(
            child: CircleAvatar(
              radius: 53,
              backgroundColor: lila,
              child: Icon(Icons.person, size: 65, color: morado),
            ),
          ),
          const SizedBox(height: 15),
          const Center(
            child: Text(
              'Mi cuenta',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: texto,
              ),
            ),
          ),
          const Center(
            child: Text(
              'Bienvenida a EVENTOS',
              style: TextStyle(color: morado),
            ),
          ),
          const SizedBox(height: 30),
          Card(
            color: Colors.white,
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person_outline, color: morado),
                  title: const Text('Información personal'),
                  subtitle: const Text('Datos de mi cuenta'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notifications_none, color: morado),
                  title: const Text('Notificaciones'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help_outline, color: morado),
                  title: const Text('Ayuda y soporte'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('Cerrar sesión'),
              style: OutlinedButton.styleFrom(foregroundColor: morado),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= IMÁGENES =================

class ImagenEvento extends StatelessWidget {
  final String url;

  const ImagenEvento({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;

        return Container(
          color: lila,
          child: const Center(child: CircularProgressIndicator(color: morado)),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: lila,
          child: const Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              size: 50,
              color: morado,
            ),
          ),
        );
      },
    );
  }
}
