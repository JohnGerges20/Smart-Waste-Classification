import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<String> _userNameFuture;

  static const List<String> _stepTitles = [
    'Choose an Image',
    'Analyze Waste',
    'Learn to Recycle',
  ];

  static const List<String> _stepDescriptions = [
    'Select an image from your gallery.',
    'Let AI identify the waste category.',
    'Discover how to recycle the material.',
  ];

  static const List<IconData> _stepIcons = [
    Icons.photo_library_outlined,
    Icons.auto_awesome,
    Icons.recycling_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _userNameFuture = _loadUserName();
  }

  // Load the saved user name.
  Future<String> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userName') ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeSection(context),
              const SizedBox(height: 25),
              _buildClassificationCard(context),
              const SizedBox(height: 32),
              _buildHowItWorksSection(context),
              const SizedBox(height: 32),
              _buildCategoriesSection(context),
              const SizedBox(height: 25),
              _buildBottomMessage(context),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  // Build the custom app bar.
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
      toolbarHeight: 76,
      titleSpacing: 20,
      title: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: colorScheme.onPrimary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.recycling_rounded,
              size: 29,
              color: colorScheme.onPrimary,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Smart Waste',
                style: textTheme.titleLarge?.copyWith(
                  fontSize: 21,
                  letterSpacing: 0.3,
                  color: colorScheme.onPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'SMART RECYCLING ASSISTANT',
                style: TextStyle(
                  fontSize: 9,
                  letterSpacing: 1.2,
                  color: colorScheme.onPrimary.withValues(alpha: 0.7),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: Icon(
            Icons.eco_outlined,
            size: 27,
            color: colorScheme.onPrimary.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }

  // Build the welcome section.
  Widget _buildWelcomeSection(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FutureBuilder<String>(
          future: _userNameFuture,
          builder: (context, snapshot) {
            final userName = snapshot.data ?? '';

            return Text(
              userName.isEmpty ? 'Welcome!' : 'Welcome, $userName!',
              style: textTheme.headlineLarge,
            );
          },
        ),
        const SizedBox(height: 8),
        Text(
          'A smarter way to make our world cleaner and greener.',
          style: textTheme.bodyLarge?.copyWith(
            height: 1.5,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // Build the main classification card.
  Widget _buildClassificationCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary, const Color(0xFF32834B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.18),
            blurRadius: 15,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: colorScheme.onPrimary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  Icons.auto_awesome,
                  color: colorScheme.onPrimary,
                  size: 27,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'SMART WASTE IDENTIFICATION',
                  style: TextStyle(
                    color: colorScheme.onPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Give Your Waste\nA Second Chance!',
            style: TextStyle(
              color: colorScheme.onPrimary,
              fontSize: 25,
              height: 1.3,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Upload an image and discover its waste category '
            'with our intelligent classification system.',
            style: TextStyle(
              color: colorScheme.onPrimary.withValues(alpha: 0.7),
              fontSize: 14,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                context.push('/classification');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme.onPrimary,
                foregroundColor: colorScheme.primary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Start Classification',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_rounded),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Build the How It Works section.
  Widget _buildHowItWorksSection(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('How It Works', style: textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(
          'Three simple steps to make waste recycling easier.',
          style: textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 145,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _stepTitles.length,
            itemBuilder: (context, index) {
              return _buildStepCard(context, index);
            },
          ),
        ),
      ],
    );
  }

  // Build an individual step card.
  Widget _buildStepCard(BuildContext context, int index) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 195,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(_stepIcons[index], color: colorScheme.primary, size: 27),
          const SizedBox(height: 10),
          Text(
            _stepTitles[index],
            style: textTheme.titleMedium?.copyWith(fontSize: 15),
          ),
          const SizedBox(height: 5),
          Text(
            _stepDescriptions[index],
            style: textTheme.bodySmall?.copyWith(height: 1.3),
          ),
        ],
      ),
    );
  }

  // Build the waste categories section.
  Widget _buildCategoriesSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Waste Categories', style: textTheme.titleLarge),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '6 Categories',
                style: TextStyle(
                  color: colorScheme.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Explore the different types of waste we can identify.',
          style: textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
        const SizedBox(height: 18),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 1.45,
          children: [
            _buildCategoryCard(
              context,
              Icons.inventory_2_outlined,
              'Cardboard',
              const Color(0xFFB47B43),
              const Color(0xFFFAF0E5),
            ),
            _buildCategoryCard(
              context,
              Icons.wine_bar_outlined,
              'Glass',
              const Color(0xFF268B73),
              const Color(0xFFE6F4EF),
            ),
            _buildCategoryCard(
              context,
              Icons.hardware_outlined,
              'Metal',
              const Color(0xFF65758B),
              const Color(0xFFEDF1F6),
            ),
            _buildCategoryCard(
              context,
              Icons.description_outlined,
              'Paper',
              const Color(0xFF4D83BD),
              const Color(0xFFEAF2FA),
            ),
            _buildCategoryCard(
              context,
              Icons.local_drink_outlined,
              'Plastic',
              const Color(0xFF9270C0),
              const Color(0xFFF1ECF8),
            ),
            _buildCategoryCard(
              context,
              Icons.delete_outline_rounded,
              'Trash',
              const Color(0xFF777777),
              const Color(0xFFF0F0F0),
            ),
          ],
        ),
      ],
    );
  }

  // Build an individual waste category card.
  Widget _buildCategoryCard(
    BuildContext context,
    IconData icon,
    String title,
    Color iconColor,
    Color cardColor,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 49,
            height: 49,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 29, color: iconColor),
          ),
          const SizedBox(height: 11),
          Text(title, style: textTheme.titleMedium),
        ],
      ),
    );
  }

  // Build the bottom message.
  Widget _buildBottomMessage(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.eco_rounded, color: colorScheme.primary, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Small actions make a big difference. '
              'Let’s build a cleaner future together!',
              style: textTheme.bodyMedium?.copyWith(
                fontSize: 13,
                height: 1.5,
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
