import 'package:flutter/cupertino.dart';

import '../../../domain/entities/book_entity.dart';

abstract class FeaturedBooksState {}

@immutable
final class FeaturedBooksInitial extends FeaturedBooksState {}

final class FeaturedBooksLoading extends FeaturedBooksState {}

final class FeaturedBooksFailure extends FeaturedBooksState {
  final String errMsg;

  FeaturedBooksFailure(this.errMsg);
}

final class FeaturedBooksSuccess extends FeaturedBooksState {
  final List<BookEntity> books;

  FeaturedBooksSuccess(this.books);
}
