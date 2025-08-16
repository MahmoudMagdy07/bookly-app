import 'package:dartz/dartz.dart';

import '../model/books.dart';



abstract class HomeRepo{
  Future<Either<String,List<Book>>>fetchAllBooks();
  Future<Either<String,List<Book>>>fetchBestSellerBooks();
}