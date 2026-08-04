import 'package:study_link/features/class/domain/entities/content_category.dart';
import 'package:study_link/features/class/domain/repositories/class_repository.dart';

class GetClassCategoriesUseCase {
  final ClassRepository classRepository;

  GetClassCategoriesUseCase({required this.classRepository});

  Future<List<ContentCategory>> call({required String classId})async{
    return await classRepository.getClassCategories(classId:classId);
  }
}