import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductFormState> {
  ProductCubit() : super(const ProductFormState());

  void onSubmit() {
    print('Cubit Sumit, el estado es: $state');
  }

  skuChanged(String value) {
    emit(state.copyWith(sku: value));
  }

  nameChanged(String value) {
    emit(state.copyWith(name: value));
  }

  descriptionChanged(String value) {
    emit(state.copyWith(description: value));
  }

  priceChanged(String value) {
    double realPrice = double.parse(value);
    emit(state.copyWith(price: realPrice));
  }

  imageChanged(String value) {
    emit(state.copyWith(image: value));
  }
}
