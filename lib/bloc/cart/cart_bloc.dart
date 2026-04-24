import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../models/cart_item_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState.initial()) {

    on<AddToCart>((event, emit) {
      List<CartItemModel> updatedItems = List.from(state.cartItems);

      int index = updatedItems.indexWhere((item) => item.product.id == event.product.id);

      if (index != -1) {
        updatedItems[index].quantity += 1;
      } else {
        updatedItems.add(CartItemModel(product: event.product));
      }

      emit(CartState(
        cartItems: updatedItems,
        totalPrice: calculateTotal(updatedItems),
      ));
    });

    on<RemoveFromCart>((event, emit) {
      List<CartItemModel> updatedItems = List.from(state.cartItems);
      updatedItems.removeWhere((item) => item.product.id == event.productId);

      emit(CartState(
        cartItems: updatedItems,
        totalPrice: calculateTotal(updatedItems),
      ));
    });

    on<ClearCart>((event, emit) {
      emit(CartState.initial());
    });
  }

  double calculateTotal(List<CartItemModel> items) {
    return items.fold(0, (sum, item) => sum + item.totalPrice);
  }
}