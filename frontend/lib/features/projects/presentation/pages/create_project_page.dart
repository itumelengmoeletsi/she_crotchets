import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/projects/data/models/project_model.dart';
import 'package:frontend/features/projects/presentation/cubit/project_cubit.dart';
import 'package:frontend/features/projects/presentation/cubit/project_state.dart';

class CreateProjectPage extends StatefulWidget {
  const CreateProjectPage({super.key});

  @override
  State<CreateProjectPage> createState() => _CreateProjectPageState();
}

class _CreateProjectPageState extends State<CreateProjectPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _hookSizeController = TextEditingController();
  final _currentRowController = TextEditingController(text: '0');
  final _targetRowController = TextEditingController(text: '0');

  @override 
  void dispose() {
    _titleController.dispose();
    _hookSizeController.dispose();
    _currentRowController.dispose();
    _targetRowController.dispose();
    super.dispose();
  }
  
  void _onSubmit() {
    if (!_formKey.currentState!.validate()) return;

    final project = ProjectModel(
      id: 0, 
      title: _titleController.text.trim(), 
      status: 'open', 
      currentRow: int.tryParse(_currentRowController.text.trim()) ?? 0, 
      targetRow: int.tryParse(_targetRowController.text.trim()) ?? 0,   
      hookSize: _hookSizeController.text.trim(), 
      timerSeconds: 0, 
      userId: 0,
    );

    context.read<ProjectCubit>().submitNewProject(project);
  }

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crochet Project'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Title
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  // add icon later maybe
                  hintText: 'Name of project',
                  labelText: 'Title: ',
                ),
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a project title';
                  } 
                  return null;
                }
              ),

              const SizedBox(height: 16),

              // hook size
              TextFormField(
                controller: _hookSizeController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: '3.2 mm',
                  labelText: 'Hook Size',
                ),
              ),

              const SizedBox(height: 16),

              // row count 
              TextFormField(
                controller: _currentRowController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '64',
                  labelText: 'Current Row Count'
                ),
              ),

              const SizedBox(height: 16),

              // target row
              TextFormField(
                controller: _targetRowController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '128',
                  labelText: 'Target Row'
                )
              ),

              const SizedBox(height: 8),

              // Buttons
              BlocConsumer<ProjectCubit, ProjectState>(
                builder: (context, state) {
                  final isSubmitting = state is ProjectSubmitting;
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
                      : const Text('Create Project'),
                  );
                }, 
                listener: (context, state) {
                  if (state is ProjectCreated) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Project "${state.project.title}" created!')));
                  }

                  if (state is ProjectError) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                  }
                }
              ),
            ],
          ),
        ),
      )
    );
  }
}