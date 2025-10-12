import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/src/shared/models/player_model.dart';

class AddEditPlayerScreen extends StatefulWidget {
  final Player? player;

  const AddEditPlayerScreen({super.key, this.player});

  @override
  AddEditPlayerScreenState createState() => AddEditPlayerScreenState();
}

class AddEditPlayerScreenState extends State<AddEditPlayerScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  int? _jerseyNumber;
  String? _position;
  File? _photo;
  int _skillLevel = 3;
  bool _isHousePlayer = false;

  final List<String> _positions = [
    'Goleiro',
    'Lateral',
    'Zagueiro',
    'Volante',
    'Meia',
    'Atacante'
  ];

  @override
  void initState() {
    super.initState();
    if (widget.player != null) {
      _name = widget.player!.name;
      _jerseyNumber = widget.player!.jerseyNumber;
      _position = widget.player!.position;
      _skillLevel = widget.player!.skillLevel!;
      _isHousePlayer = widget.player!.isHousePlayer;
      if (widget.player!.photoPath != null) {
        _photo = File(widget.player!.photoPath!);
      }
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _photo = File(pickedFile.path);
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final newPlayer = Player(
        id: widget.player?.id,
        name: _name,
        jerseyNumber: _jerseyNumber,
        position: _position,
        photoPath: _photo?.path,
        skillLevel: _skillLevel,
        isHousePlayer: _isHousePlayer,
      );
      Navigator.of(context).pop(newPlayer);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.player == null ? 'Adicionar Jogador' : 'Editar Jogador'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _photo != null ? FileImage(_photo!) : null,
                        child: _photo == null
                            ? const Icon(Icons.camera_alt, size: 50)
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: _name,
                    decoration: const InputDecoration(labelText: 'Nome'),
                    validator: (value) =>
                        value!.isEmpty ? 'Por favor, insira um nome' : null,
                    onSaved: (value) => _name = value!,
                  ),
                  TextFormField(
                    initialValue: _jerseyNumber?.toString(),
                    decoration: const InputDecoration(labelText: 'Número da Camisa'),
                    keyboardType: TextInputType.number,
                    onSaved: (value) =>
                        _jerseyNumber = value!.isEmpty ? null : int.tryParse(value),
                  ),
                  const SizedBox(height: 24),
                  const Text('Posição', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                   const SizedBox(height: 8),
                  Wrap(
                    spacing: 8.0,
                    children: _positions.map((position) {
                      return ChoiceChip(
                        label: Text(position),
                        selected: _position == position,
                        onSelected: (selected) {
                          setState(() {
                            _position = selected ? position : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  const Text('Nível de Habilidade', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Slider(
                    value: _skillLevel.toDouble(),
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: _skillLevel.toString(),
                    onChanged: (value) {
                      setState(() {
                        _skillLevel = value.toInt();
                      });
                    },
                  ),
                  SwitchListTile(
                    title: const Text('Jogador da Casa'),
                    value: _isHousePlayer,
                    onChanged: (value) {
                      setState(() {
                        _isHousePlayer = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, -1), // changes position of shadow
          ),
        ],
      ),
      child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.add),
          label: Text(widget.player == null ? 'Criar Jogador' : 'Salvar Alterações'),
          style: ElevatedButton.styleFrom(
             padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }
}
