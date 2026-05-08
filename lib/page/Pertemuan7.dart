import 'package:flutter/material.dart';

class Pertemuan7Page extends StatefulWidget {
  const Pertemuan7Page({super.key});

  @override
  State<Pertemuan7Page> createState() => _Pertemuan7PageState();
}

class _Pertemuan7PageState extends State<Pertemuan7Page>
    with SingleTickerProviderStateMixin {

  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _umurController = TextEditingController();

  String? _selectedGender;
  String? _selectedJob;
  String? _selectedWorkType;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> _jobOptions = [
    {'value': 'Admin', 'icon': Icons.support_agent, 'color': Color(0xFF2196F3)},
    {'value': 'Guru', 'icon': Icons.school, 'color': Color(0xFF9C27B0)},
    {'value': 'Programmer', 'icon': Icons.code, 'color': Color(0xFF4CAF50)},
    {'value': 'Pengusaha', 'icon': Icons.business, 'color': Color(0xFFF44336)},
  ];

  final List<Map<String, dynamic>> _workTypeOptions = [
    {'value': 'Full Time'},
    {'value': 'Part Time'},
    {'value': 'Freelance'},
    {'value': 'Kontrak'},
  ];

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _fadeAnimation =
        CurvedAnimation(parent: _animationController, curve: Curves.easeOut);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _namaController.dispose();
    _umurController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdeef3),
      appBar: AppBar(
        title: const Text("form radio 💖"),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
      ),

      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                _card(
                  child: Column(
                    children: [
                      _input(_namaController, "Nama"),
                      const SizedBox(height: 10),
                      _input(_umurController, "Umur", isNumber: true),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                _card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Jenis Kelamin"),
                      RadioListTile(
                        value: "Laki-laki",
                        groupValue: _selectedGender,
                        onChanged: (val) => setState(() => _selectedGender = val),
                        title: const Text("Laki-laki"),
                      ),
                      RadioListTile(
                        value: "Perempuan",
                        groupValue: _selectedGender,
                        onChanged: (val) => setState(() => _selectedGender = val),
                        title: const Text("Perempuan"),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                _card(
                  child: Wrap(
                    spacing: 10,
                    children: _jobOptions.map((job) {
                      return ChoiceChip(
                        label: Text(job['value']),
                        selected: _selectedJob == job['value'],
                        onSelected: (_) =>
                            setState(() => _selectedJob = job['value']),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 20),

                _card(
                  child: Column(
                    children: _workTypeOptions.map((work) {
                      return RadioListTile(
                        value: work['value'],
                        groupValue: _selectedWorkType,
                        onChanged: (val) =>
                            setState(() => _selectedWorkType = val),
                        title: Text(work['value']),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 25),

                _button("simpan 💌", _submit),
                const SizedBox(height: 10),
                _button("reset", _reset, outline: true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Card(
      elevation: 8,
      shadowColor: Colors.pink.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(padding: const EdgeInsets.all(15), child: child),
    );
  }

  Widget _input(ctrl, label, {bool isNumber = false}) {
    return TextFormField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      validator: (v) => v == null || v.isEmpty ? "wajib diisi" : null,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xfffff0f5),
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _button(String text, VoidCallback onTap, {bool outline = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: outline
              ? null
              : const LinearGradient(
                  colors: [Color(0xffff80ab), Color(0xffec407a)],
                ),
          border: outline
              ? Border.all(color: Colors.pink)
              : null,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: outline ? Colors.pink : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("berhasil 💖"),
          content: Text(
              "${_namaController.text}\n$_selectedGender\n$_selectedJob\n$_selectedWorkType"),
        ),
      );
    }
  }

  void _reset() {
    _formKey.currentState?.reset();
    _namaController.clear();
    _umurController.clear();
    setState(() {
      _selectedGender = null;
      _selectedJob = null;
      _selectedWorkType = null;
    });
  }
}