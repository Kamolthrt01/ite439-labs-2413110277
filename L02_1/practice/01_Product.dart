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

}//end of class product

void main() {
  final mouse = Product(id: 'p1', name: 'Lenovo', price: 590);
  final laptop = Product(id:'p2', name: 'Asus', price: 32900, stock: 5);

  print(mouse.name);
  print(laptop.price);
}