import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/yarn_stash/data/models/yarn_stash_model.dart';
import '../cubit/yarn_stash_cubit.dart';
import '../cubit/yarn_stash_state.dart';

class AddYarnPage extends StatefulWidget {
  const AddYarnPage({super.key});

  @override
  State<AddYarnPage> createState() => _AddYarnPageState();
}

class _AddYarnPageState extends State<AddYarnPage> {
  final _formKey = GlobalKey<FormState>();
  final _brandController = TextEditingController();
  final _colorwayController = TextEditingController();
  final _weightClassController = TextEditingController();
  final _fibreContentController = TextEditingController();
  final _skeinCountController = TextEditingController();

  @override
  void dispose() {
    _brandController.dispose();
    _colorwayController.dispose();
    _weightClassController.dispose();
    _fibreContentController.dispose();
    _skeinCountController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) return;

    final yarn = YarnStashModel(
      id: 0,
      userId: 0,
      brand: _brandController.text.trim(),
      colorway: _colorwayController.text.trim(),
      weightClass: _weightClassController.text.trim(),
      fibreContent: _fibreContentController.text.trim(),
      skeinCount: int.tryParse(_skeinCountController.text.trim()) ?? 0,
    );

    context.read<YarnStashCubit>().submitNewStash(yarn);
  }

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yarn Stash'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // brand
              TextFormField(
                controller: _brandController,
                decoration: InputDecoration(
                  labelText: 'Brand',
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a brand name.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16,),

              // colorway
              TextFormField(
                controller: _colorwayController,
                decoration: InputDecoration(
                  labelText: 'Colorway',
                ),
              ),

              const SizedBox(height: 16),

              // weight class
              TextFormField(
                controller: _weightClassController,
                decoration: InputDecoration(
                  labelText: 'Weight Class',
                ),
              ),

              const SizedBox(height: 16),

              //fiber content
              TextFormField(
                controller: _fibreContentController,
                decoration: InputDecoration(
                  labelText: 'Fiber Content',
                ),
              ),

              const SizedBox(height: 16),

              // skein count
              TextFormField(
                controller: _skeinCountController,
                decoration: InputDecoration(
                  labelText: 'Skein Count',
                ),
              ),

              const SizedBox(height: 8),

              // Buttons
              BlocConsumer<YarnStashCubit, YarnStashState>(
                builder: (context, state) {
                  final isSubmitting = state is YarnStashSubmitting;
                  return ElevatedButton(
                    onPressed: isSubmitting ? null : _onSubmit,
                    child: isSubmitting
                        ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Add Yarn to Stash'),
                  );
                },
                listener: (context, state) {
                  if (state is YarnStashCreated) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Yarn stash "${state.yarn.brand}" created!')));
                  }

                  if (state is YarnStashError) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}