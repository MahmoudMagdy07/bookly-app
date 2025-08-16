
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/books.dart';
import '../../../data/repo/home_repo.dart';
import 'best_seller_state.dart';

class BestSellerCubit extends Cubit<BestSellerState> {
  final HomeRepo homeRepo;

  BestSellerCubit(this.homeRepo) : super(BestSellerInitial());

  Future<void> getBestSellerBooks() async {
    Either<String, List<Book>> result = await homeRepo.fetchBestSellerBooks();

    result.fold(
          (String error) {
        emit(BestSellerFailure(error));
      },
          (List<Book> books) {
        emit(BestSellerSuccess(books));
      },
    );
  }
}