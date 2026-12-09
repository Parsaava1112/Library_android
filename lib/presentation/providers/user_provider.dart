import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_model.dart';
import '../../data/models/book_model.dart';

/// کاربر جاری
final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserModel?>((ref) {
  return UserProfileNotifier();
});

class UserProfileNotifier extends StateNotifier<UserModel?> {
  UserProfileNotifier() : super(null);

  void setUser(UserModel user) {
    state = user;
  }

  void clearUser() {
    state = null;
  }
}

/// وضعیت علاقه‌مندی‌ها مستقل از پروفایل کاربر نگهداری می‌شود
final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<int>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<List<int>> {
  FavoritesNotifier() : super(const []);

  void toggleFavorite(int bookId) {
    if (state.contains(bookId)) {
      state = List<int>.unmodifiable(
        state.where((id) => id != bookId),
      );
    } else {
      state = List<int>.unmodifiable([...state, bookId]);
    }
  }

  void addFavorite(int bookId) {
    if (!state.contains(bookId)) {
      state = List<int>.unmodifiable([...state, bookId]);
    }
  }

  void removeFavorite(int bookId) {
    state = List<int>.unmodifiable(
      state.where((id) => id != bookId),
    );
  }

  bool isFavorite(int bookId) => state.contains(bookId);

  void clear() {
    state = const [];
  }
}

/// فهرست کتاب‌ها
final booksProvider = FutureProvider<List<BookModel>>((ref) async {
  return const <BookModel>[];
});
