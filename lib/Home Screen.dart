// home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CardSwiperController _controller = CardSwiperController();
  final List<Car> _cars = [
    Car(
      name: 'Tesla Model S',
      image: 'assets/images/car (4).jpg',
      price: '\$79,990',
      mileage: '396 miles',
      topSpeed: '200 mph',
      acceleration: '2.3s 0-60',
    ),
    Car(
      name: 'Porsche 911',
      image: 'assets/images/car (5).jpg',
      price: '\$107,550',
      mileage: '18 mpg',
      topSpeed: '191 mph',
      acceleration: '3.5s 0-60',
    ),
    Car(
      name: 'Audi e-tron GT',
      image: 'assets/images/car (6).jpg',
      price: '\$104,900',
      mileage: '238 miles',
      topSpeed: '152 mph',
      acceleration: '3.9s 0-60',
    ),
    Car(
      name: 'Nissan GT-R',
      image: 'assets/images/car (13).jpg',
      price: '\$113,540',
      mileage: '16 mpg',
      topSpeed: '196 mph',
      acceleration: '2.9s 0-60',
    ),
    Car(
      name: 'Ford Mustang Shelby GT500',
      image: 'assets/images/car (12).jpg',
      price: '\$79,420',
      mileage: '14 mpg',
      topSpeed: '180 mph',
      acceleration: '3.5s 0-60',
    ),
    Car(
      name: 'Mercedes AMG GT',
      image: 'assets/images/car (5).jpg',
      price: '\$118,600',
      mileage: '19 mpg',
      topSpeed: '190 mph',
      acceleration: '3.7s 0-60',
    ),
    Car(
      name: 'Lamborghini Huracán',
      image: 'assets/images/car (6).jpg',
      price: '\$210,000',
      mileage: '15 mpg',
      topSpeed: '202 mph',
      acceleration: '2.9s 0-60',
    ),
    Car(
      name: 'Ferrari F8',
      image: 'assets/images/car (7).jpg',
      price: '\$276,550',
      mileage: '16 mpg',
      topSpeed: '211 mph',
      acceleration: '2.8s 0-60',
    ),
    Car(
      name: 'McLaren 720S',
      image: 'assets/images/car (8).jpg',
      price: '\$299,000',
      mileage: '18 mpg',
      topSpeed: '212 mph',
      acceleration: '2.7s 0-60',
    ),
    Car(
      name: 'Aston Martin DB11',
      image: 'assets/images/car (9).jpg',
      price: '\$205,600',
      mileage: '20 mpg',
      topSpeed: '200 mph',
      acceleration: '3.9s 0-60',
    ),
    Car(
      name: 'Jaguar F-Type',
      image: 'assets/images/car (10).jpg',
      price: '\$73,400',
      mileage: '22 mpg',
      topSpeed: '177 mph',
      acceleration: '4.9s 0-60',
    ),
    Car(
      name: 'Chevrolet Corvette',
      image: 'assets/images/car (11).jpg',
      price: '\$64,500',
      mileage: '19 mpg',
      topSpeed: '184 mph',
      acceleration: '2.9s 0-60',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 60),
        Text(
          ' Cars',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 30),
        Expanded(
          child: CardSwiper(
            controller: _controller,
            cardsCount: _cars.length,
            onSwipe: _onSwipe,
            onUndo: _onUndo,
            numberOfCardsDisplayed: 3,
            backCardOffset: const Offset(0, 0),
            padding: const EdgeInsets.all(24),
            cardBuilder: (context, index, percentThresholdX, percentThresholdY) {
              return _buildCarCard(_cars[index]);
            },
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildCarCard(Car car) {
    return GestureDetector(
      onTap: () => _flipCard(car),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E3A8A), Color(0xFF111827)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Image.asset(
                car.image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      car.price,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _onSwipe(int previousIndex, int? currentIndex, CardSwiperDirection direction) {
    return true;
  }

  bool _onUndo(int? previousIndex, int currentIndex, CardSwiperDirection direction) {
    return true;
  }

  void _flipCard(Car car) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: _buildCarDetails(car),
      ),
    );
  }

  Widget _buildCarDetails(Car car) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E3A8A), Color(0xFF111827)],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(car.image, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 20),
          Text(car.name, style: const TextStyle(fontSize: 24, color: Colors.white)),
          const SizedBox(height: 10),
          Text(car.price, style: const TextStyle(fontSize: 20, color: Colors.blue)),
          const SizedBox(height: 10),
          _buildDetailRow('Mileage', car.mileage),
          _buildDetailRow('Top Speed', car.topSpeed),
          _buildDetailRow('Acceleration', car.acceleration),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('Close', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          Text(value, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}

class Car {
  final String name;
  final String image;
  final String price;
  final String mileage;
  final String topSpeed;
  final String acceleration;

  Car({
    required this.name,
    required this.image,
    required this.price,
    required this.mileage,
    required this.topSpeed,
    required this.acceleration,
  });
}
