import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/core/network/api_client.dart';

import 'package:frontend/features/yarn_stash/data/datasources/yarn_stash_remote_datasource.dart';
import 'package:frontend/features/yarn_stash/presentation/pages/add_yarn_page.dart';
import 'package:frontend/features/yarn_stash/data/repositories/yarn_stash_repository_impl.dart';
import 'package:frontend/features/yarn_stash/presentation/cubit/yarn_stash_cubit.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      home: BlocProvider(
        create: (BuildContext context) => YarnStashCubit(YarnStashRepositoryImpl(YarnStashRemoteDatasource(ApiClient()))),
        child: const AddYarnPage(),
      )
    );
  }
}
