import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:http/http.dart' as http;
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'dart:html' as html;

// Gerenciador de tema global
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

void main() => runApp(const BMTFlowTimeApp());

class BMTFlowTimeApp extends StatelessWidget {
  const BMTFlowTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,
          theme: _buildLightTheme(),
          darkTheme: _buildDarkTheme(),
          home: const StartPage(),
        );
      },
    );
  }

  // --- TEMA CLARO: EXECUTIVE LIGHT ---
  ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'Segoe UI',
      scaffoldBackgroundColor: const Color(0xFFFDFCF9), // Papel Marfim
      colorScheme: const ColorScheme.light(
        primary: Color(0xFFB8860B), // Ouro Escurecido
        secondary: Color(0xFF1E293B), // Navy
        surface: Colors.white,
        onSurface: Color(0xFF1E293B),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFFDFCF9),
        foregroundColor: Color(0xFF1E293B),
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.black.withOpacity(0.05),
        labelStyle: const TextStyle(color: Colors.black54),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFB8860B))),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.black12)),
      ),
    );
  }

  // --- TEMA ESCURO: BMT NOIR ---
  ThemeData _buildDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Segoe UI',
      scaffoldBackgroundColor: const Color(0xFF070B14),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFFD4AF37), // Ouro
        secondary: Color(0xFF1E293B),
        surface: Color(0xFF070B14),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF070B14),
        foregroundColor: Color(0xFFD4AF37),
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xFFD4AF37), width: 0.2),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.black.withOpacity(0.3),
        labelStyle: const TextStyle(color: Colors.white30),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFD4AF37))),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.white10)),
      ),
    );
  }
}

class StartPage extends StatelessWidget {
  const StartPage({super.key});
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark 
              ? [const Color(0xFF070B14), const Color(0xFF1E293B)]
              : [const Color(0xFFFDFCF9), const Color(0xFFE2E8F0)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.speed_rounded, 
                  color: Theme.of(context).colorScheme.primary, size: 100),
              Text("BMT FlowTime",
                  style: TextStyle(
                      fontSize: 52,
                      fontWeight: FontWeight.w900,
                      color: isDark ? const Color(0xFFF5EEDA) : const Color(0xFF1E293B),
                      letterSpacing: 2.0)),
              const SizedBox(height: 70),
              OutlinedButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (context) => const PinScreen())),
                  style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Theme.of(context).colorScheme.primary),
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 25)),
                  child: Text("ACESSAR DASHBOARD",
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold))),
            ],
          ),
        ),
      ),
    );
  }
}

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});
  @override State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _pinC = TextEditingController();
  void _check() {
    if (_pinC.text == "1234") {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const ManagementPage()));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Container(
        width: 320,
        padding: const EdgeInsets.all(35),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.security_rounded, color: Theme.of(context).colorScheme.primary, size: 50),
          const SizedBox(height: 30),
          TextField(
              controller: _pinC,
              obscureText: true,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, letterSpacing: 10, color: Theme.of(context).colorScheme.primary),
              decoration: const InputDecoration(hintText: "••••"),
              onSubmitted: (v) => _check()),
          const SizedBox(height: 30),
          ElevatedButton(
              onPressed: _check,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white,
                  minimumSize: const Size(double.infinity, 55)),
              child: const Text("DESBLOQUEAR", style: TextStyle(fontWeight: FontWeight.bold))),
        ]),
      ),
    ),
  );
}

class ManagementPage extends StatefulWidget {
  const ManagementPage({super.key});
  @override State<ManagementPage> createState() => _ManagementPageState();
}

class _ManagementPageState extends State<ManagementPage> {
  final String _apiUrl = "http://127.0.0.1:8000";
  List<Map<String, dynamic>> _todos = [];
  List<Map<String, dynamic>> _filtrados = [];
  bool _loading = false;
  bool _online = false;
  Timer? _timer;

  final _nomeC = TextEditingController();
  final _cargoC = TextEditingController();
  final _valorC = TextEditingController();
  final _nascC = TextEditingController();
  final _admC = TextEditingController();
  String _statusRh = "ATIVO";
  final _movC = TextEditingController();

  @override
  void initState() {
    super.initState();
    _buscar();
    _timer = Timer.periodic(const Duration(seconds: 5), (t) => _check());
  }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  Future<void> _check() async {
    try {
      final r = await http.get(Uri.parse("$_apiUrl/ping")).timeout(const Duration(seconds: 3));
      if (mounted) setState(() => _online = r.statusCode == 200);
    } catch (e) { if (mounted) setState(() => _online = false); }
  }

  Future<void> _buscar() async {
    if (mounted) setState(() => _loading = true);
    await _check();
    try {
      final r = await http.get(Uri.parse("$_apiUrl/funcionarios"));
      if (r.statusCode == 200 && mounted) {
        setState(() {
          _todos = List<Map<String, dynamic>>.from(json.decode(r.body));
          _filtrados = _todos;
        });
      }
    } catch (e) { debugPrint(e.toString()); }
    if (mounted) setState(() => _loading = false);
  }

  void _filtrar(String b) {
    setState(() {
      _filtrados = _todos.where((f) => f['nome'].toString().contains(b.toUpperCase())).toList();
    });
  }

  void _exportarCSV() {
    String csv = 'Nome;Cargo;Salario;Status RH\n';
    for (var f in _todos) {
      csv += '${f['nome']};${f['cargo']};${f['valor']};${f['status_rh']}\n';
    }
    final bytes = utf8.encode(csv);
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "relatorio_bmt.csv")
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  void _abrirForm({Map<String, dynamic>? f}) {
    _nomeC.text = f?['nome'] ?? "";
    _cargoC.text = f?['cargo'] ?? "";
    _valorC.text = f?['valor']?.toString() ?? "";
    _nascC.text = f?['data_nascimento'] ?? "";
    _admC.text = f?['data_admissao'] ?? DateFormat('yyyy-MM-dd').format(DateTime.now());
    _statusRh = f?['status_rh'] ?? "ATIVO";

    showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Theme.of(context).cardTheme.color,
          title: Text(f == null ? "Novo Cadastro" : "Editar", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: _nomeC, decoration: const InputDecoration(labelText: "Nome")),
            TextField(controller: _cargoC, decoration: const InputDecoration(labelText: "Cargo")),
            TextField(controller: _valorC, decoration: const InputDecoration(labelText: "Salário Base"), keyboardType: TextInputType.number),
            TextField(controller: _nascC, decoration: const InputDecoration(labelText: "Nascimento (AAAA-MM-DD)")),
            TextField(controller: _admC, decoration: const InputDecoration(labelText: "Admissão (AAAA-MM-DD)")),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: _statusRh,
              dropdownColor: Theme.of(context).scaffoldBackgroundColor,
              items: ["ATIVO", "FÉRIAS", "AFASTADO"].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (v) => setState(() { _statusRh = v!; }),
              decoration: const InputDecoration(labelText: "Status RH"),
            )
          ])),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("CANCELAR")),
            ElevatedButton(
                onPressed: _online ? () {
                  final dados = {
                    'id': f?['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
                    'nome': _nomeC.text.toUpperCase(),
                    'cargo': _cargoC.text.toUpperCase(),
                    'valor': double.tryParse(_valorC.text) ?? 0.0,
                    'status': f?['status'] ?? "ATIVO",
                    'inicio': f?['inicio'] ?? DateFormat('dd/MM/yyyy').format(DateTime.now()),
                    'creditos': f?['creditos'] ?? 0.0,
                    'debitos': f?['debitos'] ?? 0.0,
                    'vales': f?['vales'] ?? 0.0,
                    'data_contratacao': f?['data_contratacao'] ?? DateTime.now().toIso8601String(),
                    'data_nascimento': _nascC.text,
                    'data_admissao': _admC.text,
                    'status_rh': _statusRh,
                  };
                  _salvar(dados);
                  Navigator.pop(ctx);
                } : null,
                style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.primary, foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white),
                child: const Text("SALVAR NO POSTGRES")),
          ],
        ));
  }

  Future<void> _salvar(Map<String, dynamic> d) async {
    await http.post(Uri.parse("$_apiUrl/salvar"), headers: {"Content-Type": "application/json"}, body: json.encode(d));
    _buscar();
  }

  void _abrirMov(Map f) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        isScrollControlled: true,
        builder: (_) => Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 30, left: 30, right: 30),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text("Ajuste: ${f['nome']}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 20),
              TextField(controller: _movC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Valor R\$")),
              const SizedBox(height: 30),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                _btnLanc("VALE", const Color(0xFFC19A6B), f, "VALE"),
                _btnLanc("BÔNUS", const Color(0xFFD4AF37), f, "CREDITO"),
                _btnLanc("DESC.", const Color(0xFF8B0000), f, "DEBITO"),
              ]),
              const SizedBox(height: 40),
            ])));
  }

  Widget _btnLanc(String t, Color c, Map f, String tipo) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: c, foregroundColor: Colors.white),
        onPressed: () {
          double v = double.tryParse(_movC.text.replaceAll(',', '.')) ?? 0;
          if (v <= 0) return;
          final edit = Map<String, dynamic>.from(f);
          if (tipo == 'VALE') edit['vales'] = double.parse(f['vales'].toString()) + v;
          if (tipo == 'CREDITO') edit['creditos'] = double.parse(f['creditos'].toString()) + v;
          if (tipo == 'DEBITO') edit['debitos'] = double.parse(f['debitos'].toString()) + v;
          _salvar(edit);
          _movC.clear();
          Navigator.pop(context);
        },
        child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)));
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    double totalLiq = _todos.fold(0, (sum, f) => sum + (double.parse(f['valor'].toString()) + double.parse(f['creditos'].toString()) - double.parse(f['debitos'].toString()) - double.parse(f['vales'].toString())));

    return Scaffold(
      appBar: AppBar(
        title: const Text("BMT DASHBOARD", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
            onPressed: () => themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark,
          ),
          IconButton(icon: const Icon(Icons.file_download_outlined), tooltip: "Exportar CSV", onPressed: _exportarCSV),
          IconButton(
            icon: const Icon(Icons.assignment_outlined), 
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (ctx) => MonthlyReportPage(funcionarios: _todos)))),
          IconButton(
            icon: const Icon(Icons.pie_chart_outline), 
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (ctx) => FinancialPage(funcionarios: _todos)))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: _buscar),
        ],
      ),
      body: Column(children: [
        Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(15),
            decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Theme.of(context).colorScheme.primary.withOpacity(0.5), width: 0.5)),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _stat("ATIVOS", _todos.length.toString(), context),
                  Column(children: [
                    Text("FOLHA LÍQUIDA", style: TextStyle(fontSize: 10, color: isDark ? Colors.white38 : Colors.black45)),
                    Text("R\$ ${totalLiq.toStringAsFixed(2)}", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary))
                  ]),
                ])),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: TextField(onChanged: _filtrar, decoration: InputDecoration(hintText: "Pesquisar por Nome...", prefixIcon: Icon(Icons.search, color: Theme.of(context).colorScheme.primary)))),
        Expanded(child: _loading ? const Center(child: CircularProgressIndicator()) : ListView.builder(
                    padding: const EdgeInsets.all(15),
                    itemCount: _filtrados.length,
                    itemBuilder: (ctx, i) {
                      final f = _filtrados[i];
                      double base = double.parse(f['valor'].toString());
                      double bonus = double.parse(f['creditos'].toString());
                      double desc = double.parse(f['debitos'].toString());
                      double vale = double.parse(f['vales'].toString());
                      double liq = base + bonus - desc - vale;

                      DateTime adm = DateTime.tryParse(f['data_admissao'] ?? "") ?? DateTime.now();
                      int meses = DateTime.now().difference(adm).inDays ~/ 30;

                      return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
                                Container(width: 45, height: 45, decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.primary.withOpacity(0.7)]), borderRadius: BorderRadius.circular(8)), child: Center(child: Text(f['nome'][0], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)))),
                                const SizedBox(width: 15),
                                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                      Text(f['nome'], style: const TextStyle(fontWeight: FontWeight.bold)),
                                      Text("${f['cargo']} • $meses meses", style: TextStyle(fontSize: 11, color: isDark ? Colors.white30 : Colors.black38))
                                    ])),
                                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                                      Text("R\$ ${liq.toStringAsFixed(2)}", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
                                      Row(mainAxisSize: MainAxisSize.min, children: [
                                        IconButton(icon: const Icon(Icons.history_rounded, size: 18), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => HistoryScreen(id: f['id'].toString(), nome: f['nome'])))),
                                        IconButton(icon: const Icon(Icons.edit_note_rounded, size: 18), onPressed: () => _abrirForm(f: f)),
                                        IconButton(icon: const Icon(Icons.delete_sweep_rounded, size: 18, color: Colors.redAccent), onPressed: () async {
                                          await http.delete(Uri.parse("$_apiUrl/deletar/${f['id']}"));
                                          _buscar();
                                        }),
                                        IconButton(icon: const Icon(Icons.add_circle_outline_rounded, size: 20), onPressed: () => _abrirMov(f)),
                                      ])
                                    ])
                              ])));
                    },
                  ))
      ]),
      floatingActionButton: FloatingActionButton.extended(onPressed: () => _abrirForm(), backgroundColor: Theme.of(context).colorScheme.primary, icon: const Icon(Icons.add), label: const Text("NOVO")),
    );
  }

  Widget _stat(String l, String v, BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(children: [
      Text(l, style: TextStyle(fontSize: 10, color: isDark ? Colors.white38 : Colors.black45)),
      Text(v, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))
    ]);
  }
}

class MonthlyReportPage extends StatelessWidget {
  final List<Map<String, dynamic>> funcionarios;
  const MonthlyReportPage({super.key, required this.funcionarios});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text("RELATÓRIO MENSAL"),
          actions: [
            IconButton(icon: const Icon(Icons.print),
                onPressed: () async {
                  final pdf = pw.Document();
                  pdf.addPage(pw.MultiPage(build: (ctx) => [
                            pw.Header(level: 0, child: pw.Text("BMT FlowTime - Relatorio")),
                            pw.Table.fromTextArray(data: funcionarios.map((f) => [f['nome'], f['cargo'], "R\$ ${f['valor']}"]).toList())
                          ]));
                  await Printing.layoutPdf(onLayout: (f) async => pdf.save());
                })
          ]),
      body: ListView.builder(padding: const EdgeInsets.all(20), itemCount: funcionarios.length,
          itemBuilder: (c, i) => Card(margin: const EdgeInsets.only(bottom: 10), child: ListTile(title: Text(funcionarios[i]['nome']), subtitle: Text(funcionarios[i]['cargo'])))));
}

class HistoryScreen extends StatefulWidget {
  final String id, nome;
  const HistoryScreen({super.key, required this.id, required this.nome});
  @override State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List _logs = [];
  @override void initState() { super.initState(); _load(); }
  _load() async {
    final r = await http.get(Uri.parse("http://127.0.0.1:8000/historico/${widget.id}"));
    setState(() => _logs = json.decode(r.body));
  }
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: Text("LOG: ${widget.nome}")),
      body: ListView.builder(itemCount: _logs.length,
          itemBuilder: (ctx, i) => Card(margin: const EdgeInsets.all(8),
              child: ListTile(
                  leading: const Icon(Icons.history, color: Color(0xFFD4AF37)),
                  title: Text("MUDOU ${_logs[i]['campo_alterado'].toString().toUpperCase()}"),
                  trailing: Text("${_logs[i]['valor_antigo']} ➔ ${_logs[i]['valor_novo']}")))));
}

class FinancialPage extends StatelessWidget {
  final List<Map<String, dynamic>> funcionarios;
  const FinancialPage({super.key, required this.funcionarios});
  @override
  Widget build(BuildContext context) {
    double total = funcionarios.fold(0, (sum, f) => sum + (double.parse(f['valor'].toString()) + double.parse(f['creditos'].toString()) - double.parse(f['debitos'].toString()) - double.parse(f['vales'].toString())));
    return Scaffold(
        appBar: AppBar(title: const Text("FINANCEIRO")),
        body: SingleChildScrollView(padding: const EdgeInsets.all(30),
            child: Column(children: [
              Container(width: double.infinity, padding: const EdgeInsets.all(35),
                  decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary]), borderRadius: BorderRadius.circular(12)),
                  child: Column(children: [
                    const Text("TOTAL A PAGAR", style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                    Text("R\$ ${total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white))
                  ])),
              const SizedBox(height: 50),
              SizedBox(height: 250,
                  child: PieChart(PieChartData(sections: funcionarios.asMap().entries.map((e) {
                        double v = double.parse(e.value['valor'].toString());
                        return PieChartSectionData(color: Colors.primaries[e.key % Colors.primaries.length], value: v > 0 ? v : 0.1, title: e.value['nome'].split(' ')[0], radius: 60, titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white));
                      }).toList()))),
              const SizedBox(height: 40),
              ...funcionarios.map((f) => ListTile(title: Text(f['nome']), trailing: Text("R\$ ${f['valor']}", style: const TextStyle(fontWeight: FontWeight.bold)))),
            ])));
  }
}