import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repo/review_repo.dart';
import 'review_state.dart';

class ReviewCubit extends Cubit<ReviewState> {
  ReviewCubit(this._reviewRepo) : super(const ReviewState());

  final ReviewRepo _reviewRepo;

  Future<void> addReview({
    required int productId,
    required double rate,
    required String comment,
  }) async {
    emit(state.copyWith(status: ReviewStatus.loading));
    try {
      await _reviewRepo.addReview(
        productId: productId,
        rate: rate,
        comment: comment,
      );
      emit(state.copyWith(status: ReviewStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: ReviewStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
