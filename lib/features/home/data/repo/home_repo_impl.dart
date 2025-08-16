
import 'package:dartz/dartz.dart';

import '../../../../helpers/network/api_service/api_service.dart';
import '../model/books.dart';
import 'home_repo.dart';

class HomeRepoImpl implements HomeRepo{
  final ApiService apiService;
  HomeRepoImpl(this.apiService);
  @override
  Future<Either<String, List<Book>>> fetchAllBooks()async {
    try {
      var response =await apiService.get(endPoint: "books/v1/volumes",query: {"q":"subject","Filtering":"free-books"});
      List<Book> books =[];
      for(var book in response["items"]){
        books.add(Book.fromJson(book));
      }
      return right(books);
    } catch (error) {
      return left(error.toString());
      // TODO
    }
  }

  @override
  Future<Either<String, List<Book>>> fetchBestSellerBooks() async{
    try {
      var response =await apiService.get(endPoint: "books/v1/volumes",query: {
        "q":"subject",
        "Filtering":"free-books",
        "Sorting":"newest"});
      List<Book> books =[];
      for(var book in response["items"]){
        books.add(Book.fromJson(book));
      }
      return right(books);
    } catch (error) {
      return left(error.toString());

    }
  }
}