import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckboxPage extends StatefulWidget {
  const CheckboxPage({super.key});

  @override
  State<CheckboxPage> createState() => _CheckboxPageState();
}

class _CheckboxPageState extends State<CheckboxPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _kelasController = TextEditingController();

  bool _isCheckedSyarat = false;

  final Map<String, bool> _hobbies = {
    'Membaca': false,
    'Olahraga': false,
    'Musik': false,
    'Game': false,
    'Traveling': false,
  };

  String _namaError = '';
  String _nimError = '';
  String _kelasError = '';
  String _hobbyError = '';
  String _errorText = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // ================= LOAD DATA =================
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _namaController.text = prefs.getString('nama') ?? '';
      _nimController.text = prefs.getString('nim') ?? '';
      _kelasController.text = prefs.getString('kelas') ?? '';
      _isCheckedSyarat = prefs.getBool('syarat') ?? false;

      List<String> savedHobbies = prefs.getStringList('hobbies') ?? [];
      for (var key in _hobbies.keys) {
        _hobbies[key] = savedHobbies.contains(key);
      }
    });
  }

  // ================= SAVE DATA =================
  Future<void> _saveData(List<String> hobbies) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('nama', _namaController.text);
    await prefs.setString('nim', _nimController.text);
    await prefs.setString('kelas', _kelasController.text);
    await prefs.setBool('syarat', _isCheckedSyarat);
    await prefs.setStringList('hobbies', hobbies);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdeef3),
      appBar: AppBar(
        title: const Text("form cantik 💖"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.pinkAccent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _cardDataDiri(),
            const SizedBox(height: 20),
            _cardHobi(),
            const SizedBox(height: 20),
            _cardSyarat(),
            const SizedBox(height: 25),
            _buttonSubmit(),
          ],
        ),
      ),
    );
  }

  // ================= CARD DATA =================
  Widget _cardDataDiri() {
    return _buildCard(
      child: Column(
        children: [
          _input(_namaController, "Nama", Icons.person, _namaError),
          _input(_nimController, "NIM", Icons.numbers, _nimError),
          _input(_kelasController, "Kelas", Icons.class_, _kelasError),
        ],
      ),
    );
  }

  // ================= CARD HOBI =================
  Widget _cardHobi() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Pilih Hobi 💌"),
          const SizedBox(height: 10),
          Wrap(
            children: _hobbies.keys.map((hobby) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: _hobbies[hobby]!
                      ? Colors.pinkAccent
                      : Colors.pink.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: _hobbies[hobby],
                      activeColor: Colors.white,
                      checkColor: Colors.pink,
                      onChanged: (val) {
                        setState(() {
                          _hobbies[hobby] = val!;
                          _hobbyError = '';
                        });
                      },
                    ),
                    Text(
                      hobby,
                      style: TextStyle(
                        color: _hobbies[hobby]!
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          if (_hobbyError.isNotEmpty)
            Text(_hobbyError, style: const TextStyle(color: Colors.red)),
        ],
      ),
    );
  }

  // ================= CARD SYARAT =================
  Widget _cardSyarat() {
    return _buildCard(
      child: Column(
        children: [
          CheckboxListTile(
            value: _isCheckedSyarat,
            onChanged: (val) {
              setState(() {
                _isCheckedSyarat = val!;
                _errorText = '';
              });
            },
            activeColor: Colors.pink,
            title: const Text("Saya setuju syarat & ketentuan"),
          ),
          if (_errorText.isNotEmpty)
            Text(_errorText, style: const TextStyle(color: Colors.red)),
        ],
      ),
    );
  }

  // ================= BUTTON =================
  Widget _buttonSubmit() {
    return GestureDetector(
      onTap: () => _validateAndSubmit(context),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xffff80ab), Color(0xffec407a)],
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Center(
          child: Text(
            "daftar sekarang 💖",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }

  // ================= INPUT =================
  Widget _input(ctrl, label, icon, error) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xfffff0f5),
          labelText: label,
          errorText: error.isNotEmpty ? error : null,
          prefixIcon: Icon(icon, color: Colors.pink),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // ================= CARD WRAPPER =================
  Widget _buildCard({required Widget child}) {
    return Card(
      elevation: 10,
      shadowColor: Colors.pink.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    );
  }

  // ================= VALIDASI =================
  void _validateAndSubmit(BuildContext context) async {
    setState(() {
      _namaError = _namaController.text.isEmpty ? "wajib diisi" : "";
      _nimError = _nimController.text.length < 8 ? "minimal 8 digit" : "";
      _kelasError = _kelasController.text.isEmpty ? "wajib diisi" : "";
      _hobbyError = !_hobbies.values.any((e) => e)
          ? "pilih minimal 1"
          : "";
      _errorText = !_isCheckedSyarat ? "wajib centang" : "";
    });

    if (_namaError.isEmpty &&
        _nimError.isEmpty &&
        _kelasError.isEmpty &&
        _hobbyError.isEmpty &&
        _errorText.isEmpty) {
      List<String> selected =
          _hobbies.keys.where((k) => _hobbies[k]!).toList();

      await _saveData(selected);

      Fluttertoast.showToast(msg: "berhasil disimpan 💖");

      _showSuccessDialog(selected);
    }
  }

  void _showSuccessDialog(List<String> hobbies) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.favorite, color: Colors.pink, size: 60),
              const SizedBox(height: 10),
              const Text("berhasil 💖"),
              Text(_namaController.text),
              Text(hobbies.join(", ")),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("ok"),
              )
            ],
          ),
        ),
      ),
    );
  }
}