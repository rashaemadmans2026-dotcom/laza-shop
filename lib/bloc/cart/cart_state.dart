import '../../models/cart_item_model.dart';

class CartState {
  final List<CartItemModel> cartItems;
  final double totalPrice;

  CartState({
    required this.cartItems,
    required this.totalPrice,
  });

  factory CartState.initial() => CartState(cartItems: [], totalPrice: 0.0);
}