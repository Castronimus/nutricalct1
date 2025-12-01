import 'package:flutter/material.dart';
import 'package:nutricalct1/database/app_database.dart';
import 'package:nutricalct1/database/dao/food_list_dao.dart';

class FoodListCrudScreen extends StatefulWidget {
  const FoodListCrudScreen({super.key});

  @override
  State<FoodListCrudScreen> createState() => _FoodListCrudScreenState();
}

class _FoodListCrudScreenState extends State<FoodListCrudScreen> {
  final db = AppDatabase.instance;
  late final FoodListDao foodDao = FoodListDao(db);

  List<FoodListTable> _foods = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadFoods();
  }

  Future<void> _loadFoods() async {
    final data = await foodDao.getAll();
    setState(() {
      _foods = data;
      _loading = false;
    });
  }

  Future<void> _deleteFood(FoodListTable food) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar alimento'),
        content: Text('¿Seguro que deseas eliminar "${food.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'Eliminar',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await foodDao.delete(food.name);
      _loadFoods();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Alimento "${food.name}" eliminado')),
      );
    }
  }

  Future<void> _openFoodForm({FoodListTable? food}) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => FoodFormScreen(
          foodDao: foodDao,
          existing: food,
        ),
      ),
    );

    if (changed == true) {
      _loadFoods();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Administrar alimentos'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _foods.isEmpty
              ? const Center(child: Text('No hay alimentos registrados'))
              : ListView.separated(
                  itemCount: _foods.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, index) {
                    final f = _foods[index];
                    return ListTile(
                      title: Text(f.name),
                      subtitle: Text(
                        '${f.typeOfFood} — ${f.amount.toStringAsFixed(0)} g base',
                      ),
                      onTap: () => _openFoodForm(food: f),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _openFoodForm(food: f),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteFood(f),
                          ),
                        ],
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openFoodForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class FoodFormScreen extends StatefulWidget {
  final FoodListDao foodDao;
  final FoodListTable? existing;

  const FoodFormScreen({
    super.key,
    required this.foodDao,
    this.existing,
  });

  @override
  State<FoodFormScreen> createState() => _FoodFormScreenState();
}

class _FoodFormScreenState extends State<FoodFormScreen> {
  // Controllers
  final _nameCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _measurementCtrl = TextEditingController(text: 'gramos');
  final _carbCtrl = TextEditingController();
  final _protCtrl = TextEditingController();
  final _caloCtrl = TextEditingController();
  final _fatCtrl = TextEditingController();
  final _typeCtrl = TextEditingController();
  final _oneCupCtrl = TextEditingController();
  final _oneUnitCtrl = TextEditingController();
  final _onePackCtrl = TextEditingController();

  bool get isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      final f = widget.existing!;
      _nameCtrl.text = f.name;
      _amountCtrl.text = f.amount.toString();
      _measurementCtrl.text = f.measurement;
      _carbCtrl.text = f.equalsToThisCarb.toString();
      _protCtrl.text = f.equalsToThisProt.toString();
      _caloCtrl.text = f.equalsToThisCalo.toString();
      _fatCtrl.text = f.equalsToThisFat.toString();
      _typeCtrl.text = f.typeOfFood;
      _oneCupCtrl.text = f.oneCup?.toString() ?? '';
      _oneUnitCtrl.text = f.oneUnit?.toString() ?? '';
      _onePackCtrl.text = f.onePack?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _amountCtrl.dispose();
    _measurementCtrl.dispose();
    _carbCtrl.dispose();
    _protCtrl.dispose();
    _caloCtrl.dispose();
    _fatCtrl.dispose();
    _typeCtrl.dispose();
    _oneCupCtrl.dispose();
    _oneUnitCtrl.dispose();
    _onePackCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    final amount = double.tryParse(_amountCtrl.text.trim());
    final measurement = _measurementCtrl.text.trim();
    final carb = double.tryParse(_carbCtrl.text.trim());
    final prot = double.tryParse(_protCtrl.text.trim());
    final calo = double.tryParse(_caloCtrl.text.trim());
    final fat = double.tryParse(_fatCtrl.text.trim());
    final type = _typeCtrl.text.trim();

    final oneCup = _oneCupCtrl.text.trim().isEmpty
        ? null
        : double.tryParse(_oneCupCtrl.text.trim());
    final oneUnit = _oneUnitCtrl.text.trim().isEmpty
        ? null
        : double.tryParse(_oneUnitCtrl.text.trim());
    final onePack = _onePackCtrl.text.trim().isEmpty
        ? null
        : double.tryParse(_onePackCtrl.text.trim());

    if (name.isEmpty ||
        amount == null ||
        carb == null ||
        prot == null ||
        calo == null ||
        fat == null ||
        type.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Completa al menos nombre, porción base y valores nutr.'),
        ),
      );
      return;
    }

    if (isEdit) {
      await widget.foodDao.update(
        name: name,
        amount: amount,
        measurement: measurement,
        equalsCarb: carb,
        equalsProt: prot,
        equalsCalo: calo,
        equalsFat: fat,
        type: type,
        oneCup: oneCup,
        oneUnit: oneUnit,
        onePack: onePack,
      );
    } else {
      await widget.foodDao.insert(
        name: name,
        amount: amount,
        measurement: measurement,
        equalsCarb: carb,
        equalsProt: prot,
        equalsCalo: calo,
        equalsFat: fat,
        type: type,
        oneCup: oneCup,
        oneUnit: oneUnit,
        onePack: onePack,
      );
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar alimento' : 'Nuevo alimento'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              readOnly: isEdit, // No dejamos cambiar la PK
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _amountCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Porción base (g)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _measurementCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Unidad base',
                      hintText: 'ej: gramos',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _carbCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Carbohidratos en porción base',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _protCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Proteínas en porción base',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _caloCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Calorías en porción base',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _fatCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Grasas en porción base',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _typeCtrl,
              decoration: const InputDecoration(
                labelText: 'Tipo de alimento (ej: Cereal, Proteína...)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Equivalencias en gramos (opcional):',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _oneCupCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: '1 taza (g)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _oneUnitCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: '1 unidad (g)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            TextField(
              controller: _onePackCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: '1 paquete (g)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: Text(isEdit ? 'Guardar cambios' : 'Crear alimento'),
                onPressed: _save,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
