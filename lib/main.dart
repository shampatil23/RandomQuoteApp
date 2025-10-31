import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const RandomQuoteApp());
}

/// Main app widget that sets up the MaterialApp
class RandomQuoteApp extends StatelessWidget {
  const RandomQuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Random Quote Generator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const QuoteGeneratorScreen(),
    );
  }
}

/// Model class to represent a quote with text and author
class Quote {
  final String text;
  final String author;

  const Quote({required this.text, required this.author});
}

/// Main screen that displays quotes and handles user interactions
class QuoteGeneratorScreen extends StatefulWidget {
  const QuoteGeneratorScreen({super.key});

  @override
  State<QuoteGeneratorScreen> createState() => _QuoteGeneratorScreenState();
}

class _QuoteGeneratorScreenState extends State<QuoteGeneratorScreen>
    with SingleTickerProviderStateMixin {
  // Predefined list of inspirational quotes
  static const List<Quote> _quotes = [
    Quote(
      text: "The only way to do great work is to love what you do.",
      author: "Steve Jobs",
    ),
    Quote(
      text: "Innovation distinguishes between a leader and a follower.",
      author: "Steve Jobs",
    ),
    Quote(
      text: "Life is what happens to you while you're busy making other plans.",
      author: "John Lennon",
    ),
    Quote(
      text: "The future belongs to those who believe in the beauty of their dreams.",
      author: "Eleanor Roosevelt",
    ),
    Quote(
      text: "It is during our darkest moments that we must focus to see the light.",
      author: "Aristotle",
    ),
    Quote(
      text: "The only impossible journey is the one you never begin.",
      author: "Tony Robbins",
    ),
    Quote(
      text: "Success is not final, failure is not fatal: it is the courage to continue that counts.",
      author: "Winston Churchill",
    ),
    Quote(
      text: "The way to get started is to quit talking and begin doing.",
      author: "Walt Disney",
    ),
    Quote(
      text: "Don't let yesterday take up too much of today.",
      author: "Will Rogers",
    ),
    Quote(
      text: "You learn more from failure than from success. Don't let it stop you. Failure builds character.",
      author: "Unknown",
    ),
    Quote(
      text: "If you are working on something that you really care about, you don't have to be pushed. The vision pulls you.",
      author: "Steve Jobs",
    ),
    Quote(
      text: "Experience is the teacher of all things.",
      author: "Julius Caesar",
    ),
    Quote(
      text: "The only true wisdom is in knowing you know nothing.",
      author: "Socrates",
    ),
    Quote(
      text: "Be yourself; everyone else is already taken.",
      author: "Oscar Wilde",
    ),
    Quote(
      text: "Two things are infinite: the universe and human stupidity; and I'm not sure about the universe.",
      author: "Albert Einstein",
    ),
  ];

  late Quote _currentQuote;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    
    // Initialize animation controller for fade effect
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    // Create fade animation
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    // Set initial random quote
    _currentQuote = _getRandomQuote();
    
    // Start the initial animation
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// Gets a random quote from the predefined list
  Quote _getRandomQuote() {
    return _quotes[_random.nextInt(_quotes.length)];
  }

  /// Handles the "New Quote" button press with animation
  void _generateNewQuote() async {
    // Fade out current quote
    await _animationController.reverse();
    
    // Update to new quote
    setState(() {
      Quote newQuote;
      do {
        newQuote = _getRandomQuote();
      } while (newQuote.text == _currentQuote.text && _quotes.length > 1);
      _currentQuote = newQuote;
    });
    
    // Fade in new quote
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Beautiful gradient background
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App title
                const Text(
                  'Random Quote Generator',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 60),
                
                // Quote container with animation
                Expanded(
                  child: Center(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Container(
                        padding: const EdgeInsets.all(32.0),
                        margin: const EdgeInsets.symmetric(horizontal: 16.0),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Quote icon
                            const Icon(
                              Icons.format_quote,
                              size: 40,
                              color: Color(0xFF667eea),
                            ),
                            
                            const SizedBox(height: 20),
                            
                            // Quote text
                            Text(
                              _currentQuote.text,
                              style: const TextStyle(
                                fontSize: 20,
                                fontStyle: FontStyle.italic,
                                color: Color(0xFF2c3e50),
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Author name
                            Text(
                              '— ${_currentQuote.author}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF667eea),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // New Quote button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _generateNewQuote,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF667eea),
                      elevation: 8,
                      shadowColor: Colors.black.withOpacity(0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: const Text(
                      'New Quote',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
