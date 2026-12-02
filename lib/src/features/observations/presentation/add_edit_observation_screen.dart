import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../data/database.dart';
import '../data/observation_repository.dart';
import '../domain/enums.dart';
import 'widgets/domain_hint_icon.dart';

class AddEditObservationScreen extends StatefulWidget {
  const AddEditObservationScreen({
    required this.repository,
    required this.onSaved,
    super.key,
    this.existing,
  });

  final ObservationRepository repository;
  final VoidCallback onSaved;

  /// When set, the form edits this observation instead of creating one.
  final Observation? existing;

  @override
  State<AddEditObservationScreen> createState() =>
      _AddEditObservationScreenState();
}

class _AddEditObservationScreenState extends State<AddEditObservationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _descriptionController;
  late final TextEditingController _latinNameController;
  late final TextEditingController _locationController;
  final _imagePicker = ImagePicker();

  Uint8List? _photoBytes;
  late DateTime _date;
  DomainHint? _domainHint;
  double? _latitude;
  double? _longitude;
  bool _locatingGps = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _descriptionController = TextEditingController(
      text: existing?.userDescription ?? '',
    );
    _latinNameController = TextEditingController(
      text: existing?.userLatinName ?? '',
    );
    _locationController = TextEditingController(text: existing?.location ?? '');
    _photoBytes = existing?.photo;
    _date = existing?.createdAt ?? DateTime.now();
    _domainHint = existing?.domainHint;
    _latitude = existing?.latitude;
    _longitude = existing?.longitude;
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _latinNameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final photo = await _imagePicker.pickImage(
      source: source,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (photo == null || !mounted) return;
    final bytes = await photo.readAsBytes();
    if (!mounted) return;
    setState(() => _photoBytes = bytes);
  }

  Future<void> _showPhotoSourceSheet() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Hacer foto'),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Elegir de la galería'),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source != null) await _pickPhoto(source);
  }

  Future<void> _captureGpsLocation() async {
    setState(() => _locatingGps = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        _showMessage('Activa la ubicación del dispositivo para usar el GPS');
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _showMessage('Permiso de ubicación denegado');
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      if (!mounted) return;
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
      });
    } finally {
      if (mounted) setState(() => _locatingGps = false);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() ||
        _photoBytes == null ||
        _domainHint == null) {
      final message = _photoBytes == null
          ? 'Añade una foto'
          : _domainHint == null
          ? 'Indica si es planta, insecto, u otro'
          : null;
      if (message != null) _showMessage(message);
      return;
    }

    final description = _descriptionController.text.trim();
    final latinName = _latinNameController.text.trim();
    final location = _locationController.text.trim();

    if (_isEditing) {
      await widget.repository.updateObservation(
        widget.existing!.id,
        photo: _photoBytes,
        userDescription: description,
        userLatinName: latinName.isEmpty ? null : latinName,
        location: location.isEmpty ? null : location,
        latitude: _latitude,
        longitude: _longitude,
        createdAt: _date,
        domainHint: _domainHint,
      );
    } else {
      await widget.repository.addObservation(
        photo: _photoBytes!,
        userDescription: description,
        userLatinName: latinName.isEmpty ? null : latinName,
        location: location.isEmpty ? null : location,
        latitude: _latitude,
        longitude: _longitude,
        createdAt: _date,
        domainHint: _domainHint,
      );
    }

    if (!mounted) return;
    widget.onSaved();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar observación' : 'Nueva observación'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            GestureDetector(
              onTap: _showPhotoSourceSheet,
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: _photoBytes == null
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add_a_photo, size: 40),
                            SizedBox(height: 8),
                            Text('Añadir foto'),
                          ],
                        ),
                      )
                    : Image.memory(
                        _photoBytes!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
              ),
            ),
            const SizedBox(height: 16),
            Text('Reino', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final option in DomainHint.values)
                  ChoiceChip(
                    avatar: DomainHintIcon(domainHint: option, size: 18),
                    label: Text(domainHintLabel(option)),
                    selected: _domainHint == option,
                    onSelected: (selected) =>
                        setState(() => _domainHint = selected ? option : null),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Descripción'),
              textCapitalization: TextCapitalization.sentences,
              minLines: 2,
              maxLines: 5,
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Obligatorio'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _latinNameController,
              decoration: const InputDecoration(
                labelText: 'Nombre científico (opcional)',
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Lugar (opcional)',
                hintText: 'p. ej. maceta norte, Parque del Retiro',
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: _locatingGps
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.my_location),
              title: Text(
                _latitude == null
                    ? 'Sin coordenadas GPS'
                    : '${_latitude!.toStringAsFixed(5)}, ${_longitude!.toStringAsFixed(5)}',
              ),
              trailing: TextButton(
                onPressed: _locatingGps ? null : _captureGpsLocation,
                child: Text(_latitude == null ? 'Capturar' : 'Actualizar'),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today_outlined),
              title: Text(DateFormat.yMMMd().format(_date)),
              trailing: const Icon(Icons.edit_calendar_outlined),
              onTap: _pickDate,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Guardar')),
          ],
        ),
      ),
    );
  }
}
