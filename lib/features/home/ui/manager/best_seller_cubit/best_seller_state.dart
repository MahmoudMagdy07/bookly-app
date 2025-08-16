
import '../../../data/model/books.dart';

abstract class BestSellerState {}

class BestSellerInitial extends BestSellerState {}

class BestSellerLoading extends BestSellerState {}

class BestSellerSuccess extends BestSellerState {
  final List<Book> books;

  BestSellerSuccess(this.books);
}

class BestSellerFailure extends BestSellerState {
  final String error;

  BestSellerFailure(this.error);
}