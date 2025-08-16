
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repo/home_repo.dart';
import 'all_books_state.dart';

class AllBooksCubit extends Cubit<AllBooksState>{
  final HomeRepo homeRepo ;

  AllBooksCubit(this.homeRepo):super(AllBooksInitial());

  getAllBooks()async{
    var data = await homeRepo.fetchAllBooks();
    data.fold((error){
      emit(AllBooksError(error));
    }, (books){
      emit(AllBooksSuccess(books));
    });
  }
}