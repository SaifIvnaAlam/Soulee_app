import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:soulee/src/features/Profile/application/location_cubit/location_cubit.dart';
import 'package:soulee/src/features/Profile/domain/models/location_model.dart';
import 'package:soulee/src/features/Profile/presentation/component/editable_field.dart';
import 'package:soulee/src/features/Profile/presentation/component/location_picker_field.dart';
import 'package:soulee/src/features/auth/domain/models/individual_profile_dto.dart';

class EditableInfoItem extends StatefulWidget {
  final EditableField field;
  final bool? noEditAccess;

  /// Callbacks
  final ValueChanged<String>? onTextChanged;
  final ValueChanged<Quality>? onQualityChanged;
  final ValueChanged<CurrentStatus>? onStatusChanged;
  final ValueChanged<Location>? onPlaceChanged;

  const EditableInfoItem({
    Key? key,
    required this.field,
    this.noEditAccess = false,
    this.onTextChanged,
    this.onQualityChanged,
    this.onStatusChanged,
    this.onPlaceChanged,
  }) : super(key: key);

  @override
  _EditableInfoItemState createState() => _EditableInfoItemState();
}

class _EditableInfoItemState extends State<EditableInfoItem> {
  bool _editing = false;
  late TextEditingController _controller;

  @override
  void initState() {
    _controller = TextEditingController(text: widget.field.value ?? '');
    super.initState();
  }

  @override
  void didUpdateWidget(covariant EditableInfoItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.field.value != oldWidget.field.value && !_editing) {
      _controller.text = widget.field.value ?? '';
    }
  }

  void _toggleEdit() {
    setState(() {
      if (_editing) {
        widget.onTextChanged?.call(_controller.text);
      }
      _editing = !_editing;
    });
  }

  Future<void> _handlePlaceSelection() async {
    final LocationCubit locationCubit = context.read<LocationCubit>();

    final selectedLocation = await showModalBottomSheet<Location>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return BlocProvider.value(
          value: locationCubit,
          child: LocationPickerField(label: "Select location", onSelected: (location) {}),
        );
      },
    );

    if (selectedLocation != null) {
      // Update cubit state
      locationCubit.select(selectedLocation);
      bool isHometown = widget.field.label == "Hometown" ? true : false;
      locationCubit.saveLocationToFirebase(selectedLocation, isHometown);

      // Update field values
      setState(() {
        widget.field.value = selectedLocation.name;
        _controller.text = selectedLocation.name;
      });

      widget.onPlaceChanged?.call(selectedLocation);
    }
  }

  Widget _buildContent() {
    switch (widget.field.type) {
      case FieldType.text:
        return _editing
            ? TextField(
              controller: _controller,
              decoration: const InputDecoration(isDense: true),
              onSubmitted: (_) => _toggleEdit(),
            )
            : Text(widget.field.value ?? widget.field.label);

      case FieldType.dropdownQuality:
        return DropdownButton<Quality>(
          isExpanded: true,
          value: widget.field.quality,
          onChanged: (val) {
            setState(() {
              if (val != null) {
                widget.onQualityChanged?.call(val);
              }
            });
          },
          items: Quality.values.map((q) => DropdownMenuItem(value: q, child: Text(getQualityLabel(q)))).toList(),
        );

      case FieldType.dropdownStatus:
        return DropdownButton<CurrentStatus>(
          isExpanded: true,
          value: widget.field.status,
          onChanged: (val) {
            setState(() {
              if (val != null) {
                widget.onStatusChanged?.call(val);
              }
            });
          },
          items: CurrentStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(getStatusLabel(s)))).toList(),
        );

      case FieldType.place:
        return GestureDetector(
          onTap: widget.noEditAccess! ? () {} : _handlePlaceSelection,
          child: Text(widget.field.value ?? 'Tap to select ${widget.field.label}'),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(widget.field.iconPath, height: 24, width: 24),
        const SizedBox(width: 8),
        Expanded(child: _buildContent()),
        if (widget.field.type == FieldType.text && widget.noEditAccess == false)
          IconButton(icon: Icon(_editing ? Icons.check : Icons.edit, size: 20), onPressed: _toggleEdit),
      ],
    );
  }
}

Future<Location?> showPlaceSearch(BuildContext context) async {
  final selectedLocation = await showModalBottomSheet<Location>(
    context: context,
    isScrollControlled: true,
    builder: (context) => LocationPickerField(label: "Select location", onSelected: (location) {}),
  );
  return selectedLocation;
}
