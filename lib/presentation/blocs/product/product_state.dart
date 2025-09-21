part of 'product_cubit.dart';

enum FormStatus { invalid, valid, validating, posting, failure }

class ProductFormState extends Equatable {
  final FormStatus formStatus;
  final String sku;
  final String name;
  final String description;
  final double price;
  final String image;

  const ProductFormState({
    this.formStatus = FormStatus.invalid,
    this.sku = '',
    this.name = '',
    this.description = '',
    this.price = 0,
    this.image = '',
  });

  ProductFormState copyWith({
    FormStatus? formStatus,
    String? sku,
    String? name,
    String? description,
    double? price,
    String? image,
  }) => ProductFormState(
    formStatus: formStatus ?? this.formStatus,
    sku: sku ?? this.sku,
    name: name ?? this.name,
    description: description ?? this.description,
    price: price ?? this.price,
    image: image ?? this.image,
  );

  @override
  List<Object> get props => [formStatus, sku, name, description, price, image];
}
