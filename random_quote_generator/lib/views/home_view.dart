import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import '../view_models/quote_view_model.dart';
import '../core/theme/app_theme.dart';
import 'widgets/quote_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F0F12), Color(0xFF2C0B14), Color(0xFF1A1A1D)],
              ),
            ),
          ),
          Positioned(
            top: -100,
            right: -50,
            child: _DecorativeOrb(color: AppTheme.accentColor.withOpacity(0.1), size: 300),
          ),
          Positioned(
            bottom: -80,
            left: -40,
            child: _DecorativeOrb(color: Colors.blueAccent.withOpacity(0.05), size: 250),
          ),
          SafeArea(
            child: Consumer<QuoteViewModel>(
              builder: (context, viewModel, child) {
                return Column(
                  children: [
                    const SizedBox(height: 16),
                    _buildAppBar(),
                    // Using Spacer or flexible padding to keep the card centered but safe
                    const Spacer(),
                    if (viewModel.quote != null)
                      QuoteCard(quote: viewModel.quote!)
                    else
                      const Center(child: Text("No quotes available.")),
                    const Spacer(),
                    _buildBottomControls(context, viewModel),
                    const SizedBox(height: 24),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Text(
      'WORDS OF WISDOM',
      style: GoogleFonts.montserrat(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        letterSpacing: 6,
        color: Colors.white70,
      ),
    );
  }

  Widget _buildBottomControls(BuildContext context, QuoteViewModel viewModel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _ActionButton(
            icon: Icons.copy_rounded,
            onPressed: () {
              viewModel.copyToClipboard();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Copied to clipboard'),
                  duration: Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                  margin: EdgeInsets.all(20),
                ),
              );
            },
          ),
          _MainButton(onPressed: viewModel.fetchNextQuote),
          _ActionButton(
            icon: Icons.share_rounded,
            onPressed: () {
              if (viewModel.quote != null) {
                Share.share('"${viewModel.quote!.text}" - ${viewModel.quote!.author}');
              }
            },
          ),
        ],
      ),
    );
  }
}

class _DecorativeOrb extends StatelessWidget {
  final Color color;
  final double size;
  const _DecorativeOrb({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color, blurRadius: 100, spreadRadius: 50)],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  const _ActionButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white10),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white70, size: 20),
        onPressed: onPressed,
      ),
    );
  }
}

class _MainButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const _MainButton({this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.accentColor,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: AppTheme.accentColor.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Text(
          'NEW QUOTE',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
