class DataConsts {
  static const String baseUrl = "https://fakestoreapi.com";

  static const String productsAPI = '/products';
  static const String cartsAPI = '/carts';
}

Map<String, dynamic> headers({bool isForm = false}) => {
  if (!isForm) "Content-Type": "application/json; charset=UTF-8",
  "Accept": "application/json",
  // if (cache.read(CacheHelper.token) != null) 'Authorization': 'Bearer ${cache.read(CacheHelper.token)}',
};