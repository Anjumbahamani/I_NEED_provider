import 'package:flutter/material.dart';
import 'package:ineed_provider/theme/app_theme.dart';
import 'package:ineed_provider/widgets/common_widgets.dart';

class RatingsReviewsScreen extends StatelessWidget {
  const RatingsReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const _RatingsAppBar(),
            const Divider(height: 1, color: Color(0xFFE5E5E5)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  children: const [
                    _RatingSummaryCard(),
                    SizedBox(height: 16),
                    _ReviewsCard(),
                    SizedBox(height: 90),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x11000000),
                    blurRadius: 8,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: PrimaryButton(label: 'Save Changes', onPressed: () {}),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingsAppBar extends StatelessWidget {
  const _RatingsAppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12).copyWith(top: 4),
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: kTextPrimary,
              ),
            ),
            const SizedBox(width: 4),
            const Text(
              'Ratings & Reviews',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- SUMMARY CARD ----------------------

class _RatingSummaryCard extends StatelessWidget {
  const _RatingSummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: Row(
        children: [
          Column(
            children: [
              const Text(
                '4.9',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: List.generate(
                  5,
                  (i) => const Icon(
                    Icons.star_rounded,
                    color: Color(0xFFFACC15),
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '128 reviews',
                style: TextStyle(fontSize: 12, color: kTextSecondary),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              children: const [
                _RatingBarRow(stars: 5, percent: 0.90, label: '90%'),
                _RatingBarRow(stars: 4, percent: 0.05, label: '5%'),
                _RatingBarRow(stars: 3, percent: 0.03, label: '3%'),
                _RatingBarRow(stars: 2, percent: 0.01, label: '1%'),
                _RatingBarRow(stars: 1, percent: 0.01, label: '1%'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBarRow extends StatelessWidget {
  final int stars;
  final double percent;
  final String label;

  const _RatingBarRow({
    required this.stars,
    required this.percent,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(
            '$stars',
            style: const TextStyle(fontSize: 11, color: kTextSecondary),
          ),
          const SizedBox(width: 2),
          const Icon(Icons.star_rounded, size: 12, color: Color(0xFFFACC15)),
          const SizedBox(width: 6),
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E5E5),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: percent,
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: kPrimaryColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: kTextSecondary),
          ),
        ],
      ),
    );
  }
}

// ---------------- REVIEWS CARD ----------------------

class _ReviewsCard extends StatelessWidget {
  const _ReviewsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Customer Reviews',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          SizedBox(height: 12),
          _ReviewTile(
            name: 'John D.',
            time: '1 week ago',
            rating: 5,
            text:
                'Professional and very polite. The work was top quality and the price was fair. I’ll definitely call them again.',
            likes: 8,
          ),
          Divider(color: Color(0xFFE5E5E5), height: 20),
          _ReviewTile(
            name: 'Michael R.',
            time: '2 weeks ago',
            rating: 4,
            text:
                'Good work overall, though it took a bit longer than originally estimated. Satisfied with the results.',
            likes: 3,
          ),
          Divider(color: Color(0xFFE5E5E5), height: 20),
          _ReviewTile(
            name: 'Emma W.',
            time: '1 month ago',
            rating: 5,
            text:
                'Very satisfied with the repair. They left the place spotless after finishing. Great attention to detail!',
            likes: 5,
          ),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final String name;
  final String time;
  final int rating;
  final String text;
  final int likes;

  const _ReviewTile({
    required this.name,
    required this.time,
    required this.rating,
    required this.text,
    required this.likes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '• $time',
              style: const TextStyle(fontSize: 11, color: kTextSecondary),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: List.generate(
            rating,
            (i) => const Icon(
              Icons.star_rounded,
              size: 16,
              color: Color(0xFFFACC15),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(text, style: const TextStyle(fontSize: 13, color: kTextPrimary)),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(
              Icons.thumb_up_alt_outlined,
              size: 16,
              color: kTextSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              likes.toString(),
              style: const TextStyle(fontSize: 11, color: kTextSecondary),
            ),
          ],
        ),
      ],
    );
  }
}
