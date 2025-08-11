import 'package:bookly/constants.dart';
import 'package:hive_flutter/adapters.dart';

import '../../domain/entities/book_entity.dart';

abstract class HomeLocalDataSources {
  List<BookEntity> fetchFeatureBooks();
  List<BookEntity> fetchNewestBooks();
}

class HomeLocalDataSourcesImpl extends HomeLocalDataSources {
  @override
  List<BookEntity> fetchFeatureBooks() {
    var box = Hive.box<BookEntity>(KFeaturedBox);
    return box.values.toList();
  }

  @override
  List<BookEntity> fetchNewestBooks() {
    var box = Hive.box<BookEntity>(KNewestBox);
    return box.values.toList();
  }
}
