import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const TravelGuideApp());
}

class TravelGuideApp extends StatelessWidget {
  const TravelGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Guide',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/destination-list': (context) => const DestinationListScreen(category: 'Beaches'),
        '/destination-detail': (context) => const DestinationDetailScreen(destination: Destination(
          id: '1',
          name: 'Sample Destination',
          description: 'Sample description',
          imageUrl: 'https://picsum.photos/400/300',
          location: 'Sample Location',
          latitude: 0.0,
          longitude: 0.0,
          categories: ['Beaches'],
          rating: 4.5,
          reviewCount: 100,
          tips: ['Tip 1', 'Tip 2'],
          images: [],
          details: {},
        )),
        '/map-view': (context) => const MapViewScreen(destination: Destination(
          id: '1',
          name: 'Sample Destination',
          description: 'Sample description',
          imageUrl: 'https://picsum.photos/400/300',
          location: 'Sample Location',
          latitude: 0.0,
          longitude: 0.0,
          categories: ['Beaches'],
          rating: 4.5,
          reviewCount: 100,
          tips: ['Tip 1', 'Tip 2'],
          images: [],
          details: {},
        )),
        '/favorites': (context) => const FavoritesScreen(),
        '/itinerary': (context) => const ItineraryPlannerScreen(),
        '/search': (context) => const SearchScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}

// ==================== SPLASH SCREEN ====================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
    _navigateToHome();
  }

  _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _animation,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.travel_explore,
                  size: 60,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 30),
            AnimatedOpacity(
              opacity: _animation.value,
              duration: const Duration(seconds: 1),
              child: Text(
                'Travel Guide',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            const SizedBox(height: 10),
            AnimatedOpacity(
              opacity: _animation.value,
              duration: const Duration(seconds: 1),
              child: Text(
                'Discover Amazing Places',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.8),
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            const SizedBox(height: 50),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== LOGIN/REGISTER SCREEN ====================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLogin = true;
  bool _isLoading = false;

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryColor,
              AppTheme.secondaryColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _isLogin ? 'Welcome Back!' : 'Create Account',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isLogin ? 'Sign in to continue your journey' : 'Join us to start exploring',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _emailController,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                                prefixIcon: Icon(Icons.email_outlined),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) return 'Please enter email';
                                if (!value.contains('@')) return 'Invalid email';
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: 'Password',
                                prefixIcon: Icon(Icons.lock_outline),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) return 'Please enter password';
                                if (value.length < 6) return 'Password too short';
                                return null;
                              },
                            ),
                            const SizedBox(height: 30),
                            _isLoading
                                ? CircularProgressIndicator(color: AppTheme.primaryColor)
                                : SizedBox(
                                    width: double.infinity,
                                    height: 56,
                                    child: ElevatedButton(
                                      onPressed: _submit,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppTheme.primaryColor,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                      ),
                                      child: Text(
                                        _isLogin ? 'Sign In' : 'Create Account',
                                        style: const TextStyle(color: Colors.white, fontSize: 16),
                                      ),
                                    ),
                                  ),
                            const SizedBox(height: 20),
                            TextButton(
                              onPressed: () => setState(() => _isLogin = !_isLogin),
                              child: Text(
                                _isLogin ? 'Create Account' : 'Already have account? Sign In',
                                style: TextStyle(color: AppTheme.primaryColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== HOME SCREEN ====================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Map<String, dynamic>> categories = [
    {'name': 'Beaches', 'icon': Icons.beach_access, 'color': Colors.blue},
    {'name': 'Mountains', 'icon': Icons.landscape, 'color': Colors.green},
    {'name': 'Cities', 'icon': Icons.location_city, 'color': Colors.orange},
    {'name': 'Historical', 'icon': Icons.account_balance, 'color': Colors.brown},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Guide'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SearchScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FavoritesScreen())),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Explore Categories',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DestinationListScreen(category: category['name']),
                        ),
                      );
                    },
                    child: Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 16),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: category['color'],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(category['icon'], color: Colors.white, size: 30),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            category['name'],
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'Featured Destinations',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildFeaturedDestinations(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ItineraryPlannerScreen()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Itinerary'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildFeaturedDestinations() {
    return Column(
      children: [
        DestinationCard(
          destination: Destination(
            id: '1',
            name: 'Bali Beach',
            description: 'Beautiful tropical paradise with white sand beaches',
            imageUrl: 'https://picsum.photos/400/300',
            location: 'Bali, Indonesia',
            latitude: -8.409518,
            longitude: 115.188919,
            categories: ['Beaches'],
            rating: 4.8,
            reviewCount: 1247,
            tips: ['Visit during dry season', 'Try local seafood'],
            images: [],
            details: {},
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DestinationDetailScreen(destination: Destination(
                  id: '1',
                  name: 'Bali Beach',
                  description: 'Beautiful tropical paradise with white sand beaches',
                  imageUrl: 'https://picsum.photos/400/300',
                  location: 'Bali, Indonesia',
                  latitude: -8.409518,
                  longitude: 115.188919,
                  categories: ['Beaches'],
                  rating: 4.8,
                  reviewCount: 1247,
                  tips: ['Visit during dry season', 'Try local seafood'],
                  images: [],
                  details: {},
                )),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        DestinationCard(
          destination: Destination(
            id: '2',
            name: 'Swiss Alps',
            description: 'Majestic mountains with stunning views',
            imageUrl: 'https://picsum.photos/400/301',
            location: 'Switzerland',
            latitude: 46.8182,
            longitude: 8.2275,
            categories: ['Mountains'],
            rating: 4.9,
            reviewCount: 892,
            tips: ['Bring warm clothes', 'Try local cheese'],
            images: [],
            details: {},
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DestinationDetailScreen(destination: Destination(
                  id: '2',
                  name: 'Swiss Alps',
                  description: 'Majestic mountains with stunning views',
                  imageUrl: 'https://picsum.photos/400/301',
                  location: 'Switzerland',
                  latitude: 46.8182,
                  longitude: 8.2275,
                  categories: ['Mountains'],
                  rating: 4.9,
                  reviewCount: 892,
                  tips: ['Bring warm clothes', 'Try local cheese'],
                  images: [],
                  details: {},
                )),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ==================== DESTINATION LIST SCREEN ====================
class DestinationListScreen extends StatelessWidget {
  final String category;
  const DestinationListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$category Destinations')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) => DestinationCard(
          destination: Destination(
            id: index.toString(),
            name: '$category Destination ${index + 1}',
            description: 'Beautiful $category destination with amazing views',
            imageUrl: 'https://picsum.photos/400/30${index + 1}',
            location: 'Location ${index + 1}',
            latitude: 0.0,
            longitude: 0.0,
            categories: [category],
            rating: 4.0 + (index * 0.2),
            reviewCount: 100 + (index * 50),
            tips: ['Tip 1', 'Tip 2'],
            images: [],
            details: {},
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DestinationDetailScreen(destination: Destination(
                  id: index.toString(),
                  name: '$category Destination ${index + 1}',
                  description: 'Beautiful $category destination with amazing views',
                  imageUrl: 'https://picsum.photos/400/30${index + 1}',
                  location: 'Location ${index + 1}',
                  latitude: 0.0,
                  longitude: 0.0,
                  categories: [category],
                  rating: 4.0 + (index * 0.2),
                  reviewCount: 100 + (index * 50),
                  tips: ['Tip 1', 'Tip 2'],
                  images: [],
                  details: {},
                )),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ==================== DESTINATION DETAIL SCREEN ====================
class DestinationDetailScreen extends StatelessWidget {
  final Destination destination;
  const DestinationDetailScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(destination.imageUrl, fit: BoxFit.cover),
              title: Text(destination.name),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(destination.name, style: Theme.of(context).textTheme.headlineSmall)),
                      IconButton(
                        icon: const Icon(Icons.map),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MapViewScreen(destination: destination)),
                          );
                        },
                      ),
                    ],
                  ),
                  Text(destination.location, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(destination.rating.toString()),
                      const SizedBox(width: 8),
                      Text('(${destination.reviewCount} reviews)'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(destination.description, style: Theme.of(context).textTheme.bodyLarge),
                  const SizedBox(height: 24),
                  const Text('Local Tips', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...destination.tips.map((tip) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lightbulb_outline, size: 16),
                        const SizedBox(width: 8),
                        Expanded(child: Text(tip)),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddToItineraryDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddToItineraryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add to Itinerary'),
        content: const Text('Choose date for this destination:'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to itinerary')));
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

// ==================== MAP VIEW SCREEN ====================
class MapViewScreen extends StatefulWidget {
  final Destination destination;
  const MapViewScreen({super.key, required this.destination});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  late GoogleMapController mapController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.destination.name} Map')),
      body: GoogleMap(
        onMapCreated: (GoogleMapController controller) {
          mapController = controller;
        },
        initialCameraPosition: CameraPosition(
          target: LatLng(widget.destination.latitude, widget.destination.longitude),
          zoom: 14.0,
        ),
        markers: {
          Marker(
            markerId: MarkerId(widget.destination.id),
            position: LatLng(widget.destination.latitude, widget.destination.longitude),
            infoWindow: InfoWindow(
              title: widget.destination.name,
              snippet: widget.destination.location,
            ),
          ),
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Downloading offline map...')));
            },
            child: const Icon(Icons.download),
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            onPressed: _showNavigationOptions,
            child: const Icon(Icons.navigation),
          ),
        ],
      ),
    );
  }

  void _showNavigationOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.directions_car),
              title: const Text('Drive'),
              onTap: () => _openNavigation('driving'),
            ),
            ListTile(
              leading: const Icon(Icons.directions_walk),
              title: const Text('Walk'),
              onTap: () => _openNavigation('walking'),
            ),
            ListTile(
              leading: const Icon(Icons.directions_transit),
              title: const Text('Transit'),
              onTap: () => _openNavigation('transit'),
            ),
          ],
        ),
      ),
    );
  }

  void _openNavigation(String mode) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening navigation for $mode')));
  }
}

// ==================== FAVORITES SCREEN ====================
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('No favorites yet', style: TextStyle(fontSize: 18, color: Colors.grey)),
            Text('Tap the heart icon to add destinations to favorites', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ==================== ITINERARY PLANNER SCREEN ====================
class ItineraryPlannerScreen extends StatefulWidget {
  const ItineraryPlannerScreen({super.key});

  @override
  State<ItineraryPlannerScreen> createState() => _ItineraryPlannerScreenState();
}

class _ItineraryPlannerScreenState extends State<ItineraryPlannerScreen> {
  final List<Map<String, dynamic>> _itineraryItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Itinerary'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addNewItem,
          ),
        ],
      ),
      body: _itineraryItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_today, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No itinerary items', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  Text('Add destinations to plan your trip'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: _itineraryItems.length,
              itemBuilder: (context, index) {
                final item = _itineraryItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.place),
                    title: Text(item['name']),
                    subtitle: Text('${item['date']} at ${item['time']}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.directions),
                      onPressed: () {},
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewItem,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _addNewItem() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add to Itinerary'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(decoration: const InputDecoration(labelText: 'Destination')),
            TextFormField(decoration: const InputDecoration(labelText: 'Date')),
            TextFormField(decoration: const InputDecoration(labelText: 'Time')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              setState(() {
                _itineraryItems.add({
                  'id': DateTime.now().millisecondsSinceEpoch.toString(),
                  'name': 'New Destination',
                  'date': '2024-01-01',
                  'time': '10:00 AM',
                });
              });
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

// ==================== SEARCH SCREEN ====================
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Destination> _searchResults = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search destinations...',
            border: InputBorder.none,
          ),
          autofocus: true,
          onChanged: (value) {
            setState(() {
              _searchResults = value.isEmpty ? [] : [
                Destination(
                  id: '1',
                  name: 'Search Result 1',
                  description: 'Search result description',
                  imageUrl: 'https://picsum.photos/400/300',
                  location: 'Location 1',
                  latitude: 0.0,
                  longitude: 0.0,
                  categories: ['Beaches'],
                  rating: 4.5,
                  reviewCount: 100,
                  tips: ['Tip 1', 'Tip 2'],
                  images: [],
                  details: {},
                ),
              ];
            });
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              _searchController.clear();
              setState(() => _searchResults = []);
            },
          ),
        ],
      ),
      body: _searchResults.isEmpty
          ? const Center(child: Text('No destinations found'))
          : ListView.builder(
              itemCount: _searchResults.length,
              itemBuilder: (context, index) => DestinationCard(
                destination: _searchResults[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DestinationDetailScreen(destination: _searchResults[index]),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

// ==================== PROFILE SCREEN ====================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 40)),
          const SizedBox(height: 16),
          const Text('John Doe', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('john.doe@example.com', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          _buildMenuButton(icon: Icons.favorite, title: 'My Favorites', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FavoritesScreen()))),
          _buildMenuButton(icon: Icons.calendar_today, title: 'My Itinerary', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ItineraryPlannerScreen()))),
          _buildMenuButton(icon: Icons.history, title: 'Travel History', onTap: () {}),
          _buildMenuButton(icon: Icons.download, title: 'Offline Maps', onTap: () {}),
          _buildMenuButton(icon: Icons.logout, title: 'Logout', onTap: () => _showLogoutDialog(context)),
        ],
      ),
    );
  }

  Widget _buildMenuButton({required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

// ==================== SETTINGS SCREEN ====================
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(title: const Text('Push Notifications'), value: true, onChanged: (value) {}),
          SwitchListTile(title: const Text('Offline Mode'), value: false, onChanged: (value) {}),
          SwitchListTile(title: const Text('Dark Mode'), value: false, onChanged: (value) {}),
          const ListTile(title: Text('Language'), subtitle: Text('English')),
          const ListTile(title: Text('About'), subtitle: Text('Travel Guide v1.0.0')),
        ],
      ),
    );
  }
}

// ==================== DESTINATION CARD WIDGET ====================
class DestinationCard extends StatelessWidget {
  final Destination destination;
  final VoidCallback onTap;

  const DestinationCard({super.key, required this.destination, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(destination.imageUrl, height: 150, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(destination.name, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(destination.location, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(destination.rating.toString()),
                      const SizedBox(width: 8),
                      Text('(${destination.reviewCount} reviews)'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== DESTINATION MODEL ====================
class Destination {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String location;
  final double latitude;
  final double longitude;
  final List<String> categories;
  final double rating;
  final int reviewCount;
  final List<String> tips;
  final List<String> images;
  final Map<String, dynamic> details;

  const Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.categories,
    required this.rating,
    required this.reviewCount,
    required this.tips,
    required this.images,
    required this.details,
  });
}