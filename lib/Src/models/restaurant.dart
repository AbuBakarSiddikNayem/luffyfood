import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:luffyfood/Src/models/cart_item.dart';
import 'package:luffyfood/Src/models/food.dart';

class Restaurant extends ChangeNotifier {
  final List<Food> _menu = [
    //burgurs
    Food(
      name: "Classic Cheeseburger",
      description:
          "A juicy, seasoned beef patty on a toasted bun, topped with melted cheddar cheese, fresh lettuce, ripe tomato, crunchy pickles, and onions, finished with ketchup and mayo for a timeless flavor.",
      imagePath: "lib/images/burgurs/classic_cheeseburger.jpg",
      price: 200,
      category: FoodCategory.Burgers,
      availableAddons: [
        Addon(name: "Extra Cheese", price: 90),
        Addon(name: "Bacon", price: 120),
        Addon(name: "Avocado", price: 100),
      ],
    ),

    Food(
      name: "Bacon BBQ Burger",
      description:
          "A flame-grilled beef patty topped with crispy bacon, smoky BBQ sauce, melted cheddar cheese, and crunchy onion rings on a toasted bun.",
      imagePath: "lib/images/burgurs/bacon_bbq_burger.jpg",
      price: 470,
      category: FoodCategory.Burgers,
      availableAddons: [
        Addon(name: "Extra Bacon", price: 120),
        Addon(name: "Fried Egg", price: 150),
        Addon(name: "Extra BBQ Sauce", price: 120),
      ],
    ),

    Food(
      name: "Chicken Burger",
      description:
          "A crispy or grilled chicken breast served on a soft bun with fresh lettuce, tomato, and creamy mayo for a lighter yet satisfying bite.",
      imagePath: "lib/images/burgurs/chicken_burger.jpg",
      price: 550,
      category: FoodCategory.Burgers,
      availableAddons: [
        Addon(name: "Cheese", price: 100),
        Addon(name: "Spicy Sauce", price: 70),
        Addon(name: "Extra Chicken", price: 250),
      ],
    ),

    Food(
      name: "Veggie Burger",
      description:
          "A flavorful plant-based patty made from vegetables and grains, topped with lettuce, tomato, onion, and vegan sauce on a toasted bun.",
      imagePath: "lib/images/burgurs/veggie_burger.jpg",
      price: 480,
      category: FoodCategory.Burgers,
      availableAddons: [
        Addon(name: "Vegan Cheese", price: 120),
        Addon(name: "Grilled Mushrooms", price: 100),
        Addon(name: "Avocado", price: 200),
      ],
    ),

    Food(
      name: "Spicy Jalapeño Burger",
      description:
          "A bold beef patty topped with pepper jack cheese, fresh jalapeños, spicy sauce, lettuce, and tomato for a fiery kick.",
      imagePath: "lib/images/burgurs/spicy_jalapeno_burger.jpg",
      price: 600,
      category: FoodCategory.Burgers,
      availableAddons: [
        Addon(name: "Extra Jalapeños", price: 70),
        Addon(name: "Bacon", price: 200),
        Addon(name: "Chipotle Sauce", price: 100),
      ],
    ),

    // SALADS
    Food(
      name: "Caesar Salad",
      description:
          "Crisp romaine lettuce tossed with creamy Caesar dressing, crunchy croutons, and grated parmesan cheese.",
      imagePath: "lib/images/salads/caesar_salad.jpg",
      price: 400,
      category: FoodCategory.Salads,
      availableAddons: [
        Addon(name: "Grilled Chicken", price: 300),
        Addon(name: "Extra Cheese", price: 100),
        Addon(name: "Bacon Bits", price: 150),
      ],
    ),

    Food(
      name: "Greek Salad",
      description:
          "Fresh tomatoes, cucumbers, olives, red onions, and feta cheese tossed in olive oil and herbs.",
      imagePath: "lib/images/salads/greek_salad.jpg",
      price: 450,
      category: FoodCategory.Salads,
      availableAddons: [
        Addon(name: "Grilled Chicken", price: 300),
        Addon(name: "Extra Feta", price: 100),
        Addon(name: "Avocado", price: 200),
      ],
    ),

    Food(
      name: "Garden Salad",
      description:
          "A light mix of lettuce, tomatoes, cucumbers, carrots, and onions served with your choice of dressing.",
      imagePath: "lib/images/salads/garden_salad.jpg",
      price: 400,
      category: FoodCategory.Salads,
      availableAddons: [
        Addon(name: "Cheese", price: 100),
        Addon(name: "Boiled Egg", price: 120),
        Addon(name: "Grilled Chicken", price: 300),
      ],
    ),

    Food(
      name: "Chicken Avocado Salad",
      description:
          "Grilled chicken breast served over fresh greens with creamy avocado slices and house dressing.",
      imagePath: "lib/images/salads/chicken_avocado_salad.jpg",
      price: 600,
      category: FoodCategory.Salads,
      availableAddons: [
        Addon(name: "Extra Avocado", price: 200),
        Addon(name: "Bacon", price: 150),
        Addon(name: "Extra Chicken", price: 250),
      ],
    ),

    Food(
      name: "Pasta Salad",
      description:
          "Chilled pasta mixed with fresh vegetables, herbs, and a light Italian dressing.",
      imagePath: "lib/images/salads/pasta_salad.jpg",
      price: 430,
      category: FoodCategory.Salads,
      availableAddons: [
        Addon(name: "Grilled Chicken", price: 300),
        Addon(name: "Extra Veggies", price: 100),
        Addon(name: "Cheese", price: 100),
      ],
    ),

    // SIDES
    Food(
      name: "French Fries",
      description: "Golden, crispy fries lightly salted and served hot.",
      imagePath: "lib/images/sides/french_fries.jpg",
      price: 250,
      category: FoodCategory.Sides,
      availableAddons: [
        Addon(name: "Cheese Sauce", price: 100),
        Addon(name: "Chili", price: 150),
        Addon(name: "Extra Salt", price: 0),
      ],
    ),

    Food(
      name: "Onion Rings",
      description: "Crispy battered onion rings fried to perfection.",
      imagePath: "lib/images/sides/onion_rings.jpg",
      price: 300,
      category: FoodCategory.Sides,
      availableAddons: [
        Addon(name: "BBQ Sauce", price: 50),
        Addon(name: "Cheese Sauce", price: 100),
        Addon(name: "Spicy Dip", price: 50),
      ],
    ),

    Food(
      name: "Mozzarella Sticks",
      description:
          "Breaded mozzarella cheese sticks served with marinara sauce.",
      imagePath: "lib/images/sides/mozzarella_sticks.jpg",
      price: 350,
      category: FoodCategory.Sides,
      availableAddons: [
        Addon(name: "Extra Marinara", price: 50),
        Addon(name: "Ranch Dip", price: 50),
        Addon(name: "Spicy Sauce", price: 50),
      ],
    ),

    Food(
      name: "Garlic Bread",
      description: "Toasted bread brushed with garlic butter and herbs.",
      imagePath: "lib/images/sides/garlic_bread.jpg",
      price: 230,
      category: FoodCategory.Sides,
      availableAddons: [
        Addon(name: "Cheese", price: 100),
        Addon(name: "Extra Garlic", price: 50),
        Addon(name: "Marinara Dip", price: 50),
      ],
    ),

    Food(
      name: "Coleslaw",
      description: "Creamy coleslaw made with fresh cabbage and carrots.",
      imagePath: "lib/images/sides/coleslaw.jpg",
      price: 200,
      category: FoodCategory.Sides,
      availableAddons: [
        Addon(name: "Extra Sauce", price: 50),
        Addon(name: "Large Size", price: 100),
        Addon(name: "Spicy Mix", price: 50),
      ],
    ),

    // DESSERTS
    Food(
      name: "Chocolate Cake",
      description:
          "Rich and moist chocolate cake topped with chocolate frosting.",
      imagePath: "lib/images/desserts/chocolate_cake.jpg",
      price: 400,
      category: FoodCategory.Desserts,
      availableAddons: [
        Addon(name: "Ice Cream Scoop", price: 150),
        Addon(name: "Extra Chocolate", price: 100),
        Addon(name: "Whipped Cream", price: 50),
      ],
    ),

    Food(
      name: "Cheesecake",
      description: "Creamy cheesecake with a buttery biscuit crust.",
      imagePath: "lib/images/desserts/cheesecake.jpg",
      price: 450,
      category: FoodCategory.Desserts,
      availableAddons: [
        Addon(name: "Strawberry Sauce", price: 100),
        Addon(name: "Chocolate Sauce", price: 100),
        Addon(name: "Whipped Cream", price: 50),
      ],
    ),

    Food(
      name: "Ice Cream",
      description: "Smooth and creamy ice cream available in multiple flavors.",
      imagePath: "lib/images/desserts/ice_cream.jpg",
      price: 300,
      category: FoodCategory.Desserts,
      availableAddons: [
        Addon(name: "Sprinkles", price: 50),
        Addon(name: "Chocolate Syrup", price: 50),
        Addon(name: "Extra Scoop", price: 150),
      ],
    ),

    Food(
      name: "Brownie",
      description: "Soft and fudge chocolate brownie baked fresh.",
      imagePath: "lib/images/desserts/brownie.jpg",
      price: 280,
      category: FoodCategory.Desserts,
      availableAddons: [
        Addon(name: "Ice Cream", price: 150),
        Addon(name: "Chocolate Sauce", price: 50),
        Addon(name: "Nuts", price: 100),
      ],
    ),

    Food(
      name: "Apple Pie",
      description:
          "Classic apple pie with cinnamon-spiced filling and flaky crust.",
      imagePath: "lib/images/desserts/apple_pie.jpg",
      price: 350,
      category: FoodCategory.Desserts,
      availableAddons: [
        Addon(name: "Ice Cream", price: 150),
        Addon(name: "Caramel Sauce", price: 100),
        Addon(name: "Whipped Cream", price: 50),
      ],
    ),

    // DRINKS
    Food(
      name: "Cola",
      description: "Chilled fizzy cola served over ice.",
      imagePath: "lib/images/drinks/cola.jpg",
      price: 150,
      category: FoodCategory.Drinks,
      availableAddons: [
        Addon(name: "Large Size", price: 100),
        Addon(name: "Extra Ice", price: 0),
        Addon(name: "Lemon Slice", price: 30),
      ],
    ),

    Food(
      name: "Orange Juice",
      description: "Fresh and refreshing orange juice.",
      imagePath: "lib/images/drinks/orange_juice.jpg",
      price: 200,
      category: FoodCategory.Drinks,
      availableAddons: [
        Addon(name: "Large Size", price: 100),
        Addon(name: "No Ice", price: 0),
        Addon(name: "Extra Pulp", price: 30),
      ],
    ),

    Food(
      name: "Milkshake",
      description:
          "Creamy milkshake available in chocolate, vanilla, or strawberry.",
      imagePath: "lib/images/drinks/milkshake.jpg",
      price: 350,
      category: FoodCategory.Drinks,
      availableAddons: [
        Addon(name: "Whipped Cream", price: 50),
        Addon(name: "Extra Flavor", price: 100),
        Addon(name: "Chocolate Chips", price: 80),
      ],
    ),

    Food(
      name: "Iced Tea",
      description: "Refreshing iced tea served cold with lemon.",
      imagePath: "lib/images/drinks/iced_tea.jpg",
      price: 170,
      category: FoodCategory.Drinks,
      availableAddons: [
        Addon(name: "Lemon Slice", price: 30),
        Addon(name: "Sweetener", price: 0),
        Addon(name: "Large Size", price: 100),
      ],
    ),

    Food(
      name: "Coffee",
      description: "Freshly brewed hot coffee with rich aroma.",
      imagePath: "lib/images/drinks/coffee.jpg",
      price: 200,
      category: FoodCategory.Drinks,
      availableAddons: [
        Addon(name: "Milk", price: 30),
        Addon(name: "Sugar", price: 0),
        Addon(name: "Extra Shot", price: 100),
      ],
    ),
  ];

  //user cart
  final List<CartItem> _cart = [];
  //delivery address which can user change/update
  String _deliveryAddress = "Dhaka, Bangladesh";
  /*
  G E T T E R S
   */
  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;
  String get deliveryAddress => _deliveryAddress;

  /*
  O P E R A T I O N S
   */

  // add to cart
  void addToCart(Food food, List<Addon> selectedAddons) {
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      //check if the food item are the same.
      bool isSameFood = item.food == food;

      //check if the list of selected addons are the same.
      bool isSameAddons = ListEquality().equals(
        item.selectedAddons,
        selectedAddons,
      );

      return isSameFood && isSameAddons;
    });

    //if item already exists, increase its quantity
    if (cartItem != null) {
      cartItem.quantity++;
    }
    //other wise, add a new cart item to the cart
    else {
      _cart.add(CartItem(food: food, selectedAddons: selectedAddons));
    }
    notifyListeners();
  }

  // remove from cart
  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);

    if (cartIndex != -1) {
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } else {
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  // get total price of cart
  double getTotalPrice() {
    double tolal = 0.0;

    for (CartItem cartItem in _cart) {
      double itemTotal = cartItem.food.price;

      for (Addon addon in cartItem.selectedAddons) {
        itemTotal += addon.price;
      }

      tolal += itemTotal * cartItem.quantity;
    }
    return tolal;
  }

  // get total number of items in cart

  int getTotalItemCount() {
    int tolalItemCount = 0;

    for (CartItem cartItem in _cart) {
      tolalItemCount += cartItem.quantity;
    }
    return tolalItemCount;
  }

  // clear cart

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  //update delivery address
  void updateDeliveryAddress(String newAddress) {
    _deliveryAddress = newAddress;
    notifyListeners();
  }

  /* 
  H E L P E R S
   */

  //generate a receipt
  String displayCartReceipt() {
    final receipt = StringBuffer();
    receipt.writeln("Here is your receipt");
    receipt.writeln();

    //format the date to include up to second only
    String formattedDate = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(DateTime.now());

    receipt.writeln(formattedDate);
    receipt.writeln();
    receipt.writeln("-----------------");

    for (final cartItem in _cart) {
      receipt.writeln(
        "${cartItem.quantity} x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}",
      );
      if (cartItem.selectedAddons.isNotEmpty) {
        receipt.writeln(
          "    Add-ons: ${_formatAddons(cartItem.selectedAddons)}",
        );
      }
      receipt.writeln();
    }
    receipt.writeln("-----------------");
    receipt.writeln();
    receipt.writeln("Total ItemL ${getTotalItemCount()}");
    receipt.writeln("Total ItemL ${_formatPrice(getTotalPrice())})");
    receipt.writeln();
    receipt.writeln("Delivery Address: $deliveryAddress");

    return receipt.toString();
  }

  //format double value into money
  String _formatPrice(double price) {
    return "\$${price.toStringAsFixed(2)}";
  }

  // format list of addons into a string summary
  String _formatAddons(List<Addon> addons) {
    return addons
        .map((addon) => "${addon.name}(${_formatPrice(addon.price)})")
        .join(", ");
  }
}
