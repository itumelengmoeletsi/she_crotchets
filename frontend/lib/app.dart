import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/core/network/api_client.dart';
import 'package:frontend/features/projects/data/datasources/project_remote_datasource.dart';
import 'package:frontend/features/projects/presentation/pages/create_project_page.dart';
import 'package:frontend/features/projects/data/repositories/project_repository_impl.dart';
import 'package:frontend/features/projects/presentation/cubit/project_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: BlocProvider(
        create: (BuildContext context) => ProjectCubit(ProjectRepositoryImpl(ProjectRemoteDatasource(ApiClient()))),
        child: const CreateProjectPage(),
      )
    );
  }
}
