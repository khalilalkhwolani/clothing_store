import 'package:flutter_test/flutter_test.dart';
import 'package:myprojectshop/model/cart_item_model.dart';
import 'package:myprojectshop/model/product_model.dart';

void main() {
  final product = Product(id: 7, name: 'Shirt', price: 12.50, stock: 4);
  final item = CartItem(id: 2, userId: 1, productId: 7, quantity: 2, product: product);

  test('changing quantity recalculates the line total without altering the original', () {
    final updated = item.copyWith(quantity: 3);
    expect(updated.totalPrice, 37.50);
    expect(item.totalPrice, 25.00);
    expect(updated.productId, item.productId);
  });

  test('restoring a saved line preserves product, owner and subtotal', () {
    final restored = CartItem.fromMap(item.toMap());
    expect(restored.userId, 1);
    expect(restored.product.name, 'Shirt');
    expect(restored.quantity, 2);
    expect(restored.totalPrice, 25.00);
  });
}
