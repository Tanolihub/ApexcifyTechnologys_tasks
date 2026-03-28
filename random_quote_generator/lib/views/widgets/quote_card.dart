import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/quote.dart';
import '../../core/theme/app_theme.dart';

class QuoteCard extends StatelessWidget {
  final Quote quote;

  const QuoteCard({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            width: MediaQuery.of(context).size.width * 0.88,
            // Safe constraints for the card
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.65,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: Colors.white.withOpacity(0.12),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.format_quote_rounded,
                  size: 40,
                  color: AppTheme.accentColor.withOpacity(0.6),
                ),
                const SizedBox(height: 16),
                
                // Quote Text - Scrollable if too long
                Flexible(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Text(
                      quote.text,
                      style: AppTheme.quoteStyle.copyWith(
                        fontSize: quote.text.length > 150 ? 24 : 28,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Author Name - No dividers, complete name shown
                Text(
                  "— ${quote.author}",
                  style: AppTheme.authorStyle.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.95, 0.95)),
          ),
        ),
      ),
    );
  }
}
