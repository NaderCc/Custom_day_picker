import 'package:flutter_bloc/flutter_bloc.dart' show Cubit;

class DayPickerCubit extends Cubit<int> {
  DayPickerCubit() : super(0);

  void updateIndex(int index) => emit(index);
}