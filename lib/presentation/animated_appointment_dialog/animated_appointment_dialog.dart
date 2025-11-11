import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../my_appointments/widget/appointment_widget.dart';

class AnimatedDialogContent extends StatefulWidget {
  final Map<String, dynamic> item;

  const AnimatedDialogContent({required this.item, Key? key}) : super(key: key);

  @override
  State<AnimatedDialogContent> createState() => _AnimatedDialogContentState();
}

class _AnimatedDialogContentState extends State<AnimatedDialogContent>
    with TickerProviderStateMixin {
  late final AnimationController _dialogController;
  late final AnimationController _contentController;

  late final Animation<double> _scaleAnimation;
  late final Animation<double> _opacityAnimation;
  late final Animation<Offset> _offsetAnimation;

  late final Animation<double> _titleFade;
  late final Animation<double> _categoryFade;
  late final Animation<double> _timeFade;
  late final Animation<double> _descFade;
  late final Animation<double> _buttonFade;

  @override
  void initState() {
    super.initState();

    _dialogController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _dialogController, curve: Curves.easeOutBack),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _dialogController, curve: Curves.easeIn),
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _dialogController, curve: Curves.easeOut));

    _contentController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _titleFade = CurvedAnimation(
      parent: _contentController,
      curve: const Interval(0.0, 0.2, curve: Curves.easeIn),
    );
    _categoryFade = CurvedAnimation(
      parent: _contentController,
      curve: const Interval(0.2, 0.4, curve: Curves.easeIn),
    );
    _timeFade = CurvedAnimation(
      parent: _contentController,
      curve: const Interval(0.4, 0.6, curve: Curves.easeIn),
    );
    _descFade = CurvedAnimation(
      parent: _contentController,
      curve: const Interval(0.6, 0.8, curve: Curves.easeIn),
    );
    _buttonFade = CurvedAnimation(
      parent: _contentController,
      curve: const Interval(0.8, 1.0, curve: Curves.easeIn),
    );

    _dialogController.forward().then((_) => _contentController.forward());
  }

  @override
  void dispose() {
    _dialogController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacityAnimation,
      child: SlideTransition(
        position: _offsetAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.all(20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0A2240).withOpacity(0.25),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0A2240), Color(0xFF1E3A8A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FadeTransition(
                          opacity: _titleFade,
                          child: Row(
                            children: [
                              const Icon(Icons.info_outline,
                                  color: Colors.white),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  widget.item['title'] ?? 'Details',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            FadeTransition(
                              opacity: _categoryFade,
                              child: AppointmentWidget.buildInfoChip(
                                icon: Icons.category,
                                text: widget.item['category'] ?? '-',
                              ),
                            ),
                            const SizedBox(width: 8),
                            FadeTransition(
                              opacity: _timeFade,
                              child: AppointmentWidget.buildInfoChip(
                                icon: Icons.access_time,
                                text: widget.item['time'] ?? '-',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Content
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FadeTransition(
                          opacity: _descFade,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Description",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF0A2240),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                widget.item['description'] ??
                                    'No description available',
                                style: const TextStyle(
                                  color: Colors.black87,
                                  height: 1.5,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        FadeTransition(
                          opacity: _buttonFade,
                          child: AppointmentWidget.buildActionButton(
                            text: "Close",
                            isPrimary: true,
                            onPressed: () => Get.back(),
                          ),
                        ),
                      ],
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
