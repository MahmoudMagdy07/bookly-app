
import '../../../data/model/books.dart';

abstract class AllBooksState{}
class AllBooksInitial extends AllBooksState{}
class AllBooksLoading extends AllBooksState{}
class AllBooksSuccess extends AllBooksState{
  final List<Book> books;


  AllBooksSuccess(this.books);}
class AllBooksError extends AllBooksState{
  final String error;

  AllBooksError(this.error);
}