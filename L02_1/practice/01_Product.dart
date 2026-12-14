import 'dart:io';

class Product{
 //field
 final String id;
 final String name;
 final double price;
 final int stock;

 //constuctor
 Product({
   required this.id,
   required this.name,
   required this.price,
   this.stock = 0,
 });
// To string method
 String shippingLabel(){
   return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
 }
 String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';


 //grtter method
 bool get isinstock => stock > 0;

 String get priceWithvat => (price * 1.07).toStringAsFixed(2);

}//end of class product

class Book extends Product {
  final String author;
  
  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

}// end Book
     String shippingLabel() => 'ส่งฟรีทุกกรณี';

void main() {
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id:'p2', name: 'Asus', price: 32900, stock: 5);

  print(mouse.name);
  print(laptop.price);



  //เรียกใช้ method to string
  print(mouse);
  print(laptop.shippingLabel());

  //เรียกใช้ getter method 
  print(mouse.isinstock);
  print(laptop.priceWithvat);

// กำหนด object class book
final book = Book(id: 'b1', name: 'เรียน', price: 450,stock: 3, author: 'Natchar');
print(book.isinstock);

 final cart = <Product>{mouse, laptop, book};
 for(final item in cart){
  print('${item.name} → ${item.shippingLabel()}');
 }
}//end of main medthod

