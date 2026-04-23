import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/services/dio_client.dart';
import '../../data/models/cart_model.dart';

enum CartStatus { initial, loading, loaded, error }

class CartProvider extends ChangeNotifier {
  CartStatus _status = CartStatus.initial;
  CartResponseModel? _cartData;
  String? _error;

  CartStatus get status => _status;
  CartResponseModel? get cartData => _cartData;
  String? get error => _error;

  // 1. Ambil data keranjang
  Future<void> fetchCart() async {
    _status = CartStatus.loading;
    notifyListeners();

    try {
      final response = await DioClient.instance.get(ApiConstants.cart);
      if (response.data['data'] != null) {
        _cartData = CartResponseModel.fromJson(response.data['data']);
      } else {
        _cartData = const CartResponseModel(items: [], totalItems: 0, totalPrice: 0.0);
      }
      _status = CartStatus.loaded;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Gagal memuat keranjang';
      _status = CartStatus.error;
    } catch (e) {
      _error = 'Kesalahan internal: $e';
      _status = CartStatus.error;
    }
    notifyListeners();
  }

  // 2. Tambah ke keranjang
  Future<bool> addToCart(int productId, {int quantity = 1}) async {
    _status = CartStatus.loading;
    notifyListeners();

    try {
      await DioClient.instance.post(
        ApiConstants.cart,
        data: {
          'product_id': productId,
          'quantity': quantity,
        },
      );
      await fetchCart(); // Refresh cart data
      return true;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Gagal menambahkan produk';
      _status = CartStatus.error;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Kesalahan internal: $e';
      _status = CartStatus.error;
      notifyListeners();
      return false;
    }
  }

  // 3. Hapus dari keranjang
  Future<bool> removeItem(int cartItemId) async {
    _status = CartStatus.loading;
    notifyListeners();

    try {
      await DioClient.instance.delete('${ApiConstants.cart}/$cartItemId');
      await fetchCart(); // Refresh cart data
      return true;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Gagal menghapus produk';
      _status = CartStatus.error;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Kesalahan internal: $e';
      _status = CartStatus.error;
      notifyListeners();
      return false;
    }
  }

  // 4. Checkout
  Future<bool> checkout(String address, String notes) async {
    _status = CartStatus.loading;
    notifyListeners();

    try {
      await DioClient.instance.post(
        ApiConstants.checkout,
        data: {
          'shipping_address': address,
          'notes': notes,
        },
      );
      // Checkout sukses, cart biasanya dikosongkan dari backend
      _cartData = const CartResponseModel(items: [], totalItems: 0, totalPrice: 0.0);
      _status = CartStatus.loaded;
      notifyListeners();
      return true;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Gagal melakukan checkout';
      _status = CartStatus.error;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Kesalahan internal: $e';
      _status = CartStatus.error;
      notifyListeners();
      return false;
    }
  }
}
