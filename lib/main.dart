import 'package:flutter/material.dart';

void main() {
  runApp(const QuickFoodApp());
}

class QuickFoodApp extends StatelessWidget {
  const QuickFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuickFood',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: false, // Mantiene el look clásico y consistente
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

/* ================= CARRITO GLOBAL ================= */

class CartService {
  static List<Map<String, dynamic>> items = [];

  static void addItem(Map<String, dynamic> product) {
    items.add(product);
  }

  static int count() => items.length;

  static double total() {
    double total = 0;
    for (var item in items) {
      final price = (item["price"] is int)
          ? (item["price"] as int).toDouble()
          : (item["price"] as double);
      total += price;
    }
    return total;
  }

  static void clear() => items.clear();
}

/// ================= MODELO =================
class Producto {
  final String nombre;
  final String descripcion;
  final double precio;
  final String imagen;

  Producto({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagen,
  });
}

/// ================= DATOS =================
final List<Producto> productos = [
  Producto(
    nombre: "Hamburguesa Clásica",
    descripcion: "Hamburguesa con carne, queso y vegetales frescos.",
    precio: 15000,
    imagen: "https://images.unsplash.com/photo-1568901346375-23c9450c58cd",
  ),
  Producto(
    nombre: "Pizza Pepperoni",
    descripcion: "Pizza artesanal con abundante pepperoni y queso.",
    precio: 22000,
    imagen:
        "https://www.saborusa.com/wp-content/uploads/2019/10/Celebremos-con-una-deliciosa-y-tradicional-pizza-de-pepperoni-Foto-destacada.png",
  ),
  Producto(
    nombre: "Hot Dog Especial",
    descripcion: "Perro caliente con salsas especiales y papas chips.",
    precio: 12000,
    imagen:
        "https://eldiariony.com/wp-content/uploads/sites/2/2022/07/Hot-dogs-shutterstock_306118160.jpg?w=1200",
  ),
];

/* ======== Helper para botón de carrito con badge ======== */
Widget _buildCartAction(BuildContext context, {Color badgeColor = Colors.red}) {
  final count = CartService.count();

  return Stack(
    clipBehavior: Clip.none,
    children: [
      IconButton(
        icon: const Icon(Icons.shopping_cart),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen()),
          );
        },
      ),
      if (count > 0)
        Positioned(
          right: 6,
          top: 6,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$count',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ),
    ],
  );
}

/// ================= PANTALLA INICIO =================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setState(() {}); // refresca el badge al volver
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text("🍔 QUICK FOOD"),
        backgroundColor: Colors.orange,
        centerTitle: true,
        actions: [
          _buildCartAction(context),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                "Ordena rápido y fácil desde tu celular",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CatalogoScreen()),
                  );
                  setState(() {}); // actualiza badge al volver
                },
                child: const Text(
                  "Ver Productos",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ================= CATÁLOGO =================
class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo"),
        backgroundColor: Colors.orange,
        actions: [
          _buildCartAction(context),
        ],
      ),
      body: ListView.builder(
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final producto = productos[index];

          return Card(
            margin: const EdgeInsets.all(12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  producto.imagen,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                producto.nombre,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("\$${producto.precio.toStringAsFixed(0)}"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetalleScreen(producto: producto),
                  ),
                );
                setState(() {}); // actualiza el badge al volver
              },
            ),
          );
        },
      ),
    );
  }
}

/// ================= DETALLE =================
class DetalleScreen extends StatefulWidget {
  final Producto producto;

  const DetalleScreen({super.key, required this.producto});

  @override
  State<DetalleScreen> createState() => _DetalleScreenState();
}

class _DetalleScreenState extends State<DetalleScreen> {
  @override
  Widget build(BuildContext context) {
    final producto = widget.producto;
    return Scaffold(
      appBar: AppBar(
        title: Text(producto.nombre),
        backgroundColor: Colors.orange,
        actions: [
          _buildCartAction(context),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Image.network(
                producto.imagen,
                height: 220,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              Text(
                producto.nombre,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "\$${producto.precio.toStringAsFixed(0)}",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                producto.descripcion,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  CartService.addItem({
                    "name": producto.nombre,
                    "price": producto.precio,
                    "image": producto.imagen,
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Producto agregado al carrito"),
                      duration: Duration(seconds: 1),
                    ),
                  );

                  setState(() {}); // refresca el badge de este AppBar
                },
                child: const Text("Agregar al carrito"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= CARRITO ================= */

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final total = CartService.total();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Carrito"),
        backgroundColor: Colors.orange,
      ),
      body: SafeArea(
        child: CartService.items.isEmpty
            ? const Center(child: Text("El carrito está vacío"))
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: CartService.items.length,
                      itemBuilder: (context, index) {
                        var item = CartService.items[index];

                        return ListTile(
                          leading: SizedBox(
                            width: 60,
                            child: Image.network(
                              item["image"],
                              fit: BoxFit.contain,
                            ),
                          ),
                          title: Text(item["name"]),
                          subtitle: Text(
                            "\$${(item["price"] as double).toStringAsFixed(0)}",
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final totalPagar = CartService.total();
                        setState(() {
                          CartService.clear();
                        });
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Pedido confirmado"),
                            content: Text(
                              "Total pagado: \$${totalPagar.toStringAsFixed(0)}",
                            ),
                          ),
                        );
                      },
                      child: Text(
                        "Confirmar Pedido - \$${total.toStringAsFixed(0)}",
                      ),
                    ),
                  )
                ],
              ),
      ),
    );
  }
}