// python protocol
// defines what operations exist without caring whether data comes from FastAPI, SQLite, or mock data

import 'package:frontend/core/error/failures.dart';
import 'package:frontend/features/projects/domain/entities/project.dart';
import 'package:frontend/features/projects/data/models/project_model.dart';

abstract class ProjectRepository {
  Future<({Project? project, Failure? failure})> createProject(ProjectModel project);
}

