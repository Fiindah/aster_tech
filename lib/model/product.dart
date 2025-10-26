class Product {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> imageUrls;

  const Product({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.imageUrls,
  });
}

var productList = [
  Product(
    name: "Wireless Headphones X1",
    description:
        "Headphone nirkabel dengan noise cancelling aktif dan desain ringan.",
    price: 2999000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7-mpzYEgBSoKjZGSRlcyP4BUg0DygcV1LYiUSMtQDIg&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRSc93JqLXBqhEvgS4YonrMUEgXOcH4uhuYU3CM2hXNwQ&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR7-mpzYEgBSoKjZGSRlcyP4BUg0DygcV1LYiUSMtQDIg&s=10",
    ],
  ),
  Product(
    name: "MacBook Air M4 2025",
    description:
        "Laptop Apple M-series terbaru dengan performa tinggi dan efisiensi daya.",
    price: 24500000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqaopMwH4K0O20VyIB7f7wSdFeTy7LFep8DCx74sST4g&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTC_nyBLVu9vUv94XrhmMVThx95Sjcv7Yp0hJWTe1pHXQ&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQqaopMwH4K0O20VyIB7f7wSdFeTy7LFep8DCx74sST4g&s=10",
    ],
  ),
  Product(
    name: "Gaming Mouse Ultra",
    description:
        "Mouse gaming ergonomis dengan pencahayaan RGB dan sensor presisi tinggi.",
    price: 850000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCYXL-oWK8c8G_b5CtevxRdFdygeGfHuNOf2xioglD9Q&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXpettbwfQ1edLpra2L9RIKIxScEYKc5eQF6Bba_kz5Q&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCYXL-oWK8c8G_b5CtevxRdFdygeGfHuNOf2xioglD9Q&s=10",
    ],
  ),
  Product(
    name: "Smartwatch Active 2025",
    description:
        "Jam tangan pintar dengan sensor detak jantung, GPS, dan pelacak tidur.",
    price: 3200000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDf9DHd4NxLdN78msrxvHzjJYpqR1x2Ynj9Sgy-dTmBQ&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQwu5pDj9PqFuJNPvAH1mjyCDwErxp-FiJdBD1hnHxyZQ&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDf9DHd4NxLdN78msrxvHzjJYpqR1x2Ynj9Sgy-dTmBQ&s=10",
    ],
  ),
  Product(
    name: "Light Desktop Setup",
    description:
        "Setup minimalis dengan monitor ultrawide dan pencahayaan lembut.",
    price: 7200000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1UB9cxkRdlxJURSpY_65NUVch8K_WRunfhQeRUSp5Jg&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRSmqvE_Q_onJsquY-hIYiSaY2OZL2IQMOLg359n2QqQg&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT1UB9cxkRdlxJURSpY_65NUVch8K_WRunfhQeRUSp5Jg&s=10",
    ],
  ),
  Product(
    name: "Compact Camera Pro",
    description:
        "Kamera digital ringan dengan sensor besar dan video 4K berkualitas tinggi.",
    price: 5400000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdKH3Me72chouoHVV_vR_dFut42b8CPC0XsF043QPOYA&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxPy9-vToT-2ZLQlnM9fLXZK92iPRbzZ51XzXrzglwxw&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdKH3Me72chouoHVV_vR_dFut42b8CPC0XsF043QPOYA&s=10",
    ],
  ),
  Product(
    name: "Earbuds True Wireless",
    description:
        "Earbud tanpa kabel dengan suara jernih dan baterai tahan 20 jam.",
    price: 1850000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbzG5BevI8ZPywNEVf1tkDFp2gRiPnUoWeeBpBgFM8dA&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRCqNlagiU36lUdwSiND2vW7DWYBZKlWfgW9VovzSIfwA&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbzG5BevI8ZPywNEVf1tkDFp2gRiPnUoWeeBpBgFM8dA&s=10",
    ],
  ),
  Product(
    name: "Mechanical Keyboard Retro",
    description:
        "Keyboard mekanik bergaya retro dengan switch tactile dan backlight putih hangat.",
    price: 1120000,
    imageUrl:
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHKxa2Uh-cEZFz77ut9xE0F-gqMUDQhafjj6MViuBBOw&s=10",
    imageUrls: [
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRrolgodIlcplug00JvtXi93DMRqhVFCWUBjY8SLPZjiQ&s=10",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHKxa2Uh-cEZFz77ut9xE0F-gqMUDQhafjj6MViuBBOw&s=10",
    ],
  ),
];
