import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:metro_med_grp/presentation/my_appointments/widget/appointment_widget.dart';

class AnimatedMeetingDialog extends StatefulWidget {
  final Map<String, dynamic> item;
  const AnimatedMeetingDialog({required this.item, super.key});

  @override
  State<AnimatedMeetingDialog> createState() => _AnimatedMeetingDialogState();
}

class _AnimatedMeetingDialogState extends State<AnimatedMeetingDialog>
    with TickerProviderStateMixin {
  late AnimationController _dialogController;
  late AnimationController _contentController;

  late Animation<double> _scale;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  late Animation<double> _titleFade;
  late Animation<double> _timeFade;
  late Animation<double> _hostFade;
  late Animation<double> _descFade;
  late Animation<double> _buttonFade;

  @override
  void initState() {
    super.initState();

    _dialogController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _contentController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _scale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _dialogController, curve: Curves.easeOutBack),
    );
    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _dialogController, curve: Curves.easeIn),
    );
    _slide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _dialogController, curve: Curves.easeOut),
    );

    _titleFade = CurvedAnimation(parent: _contentController, curve: const Interval(0, 0.2));
    _timeFade = CurvedAnimation(parent: _contentController, curve: const Interval(0.2, 0.4));
    _hostFade = CurvedAnimation(parent: _contentController, curve: const Interval(0.4, 0.6));
    _descFade = CurvedAnimation(parent: _contentController, curve: const Interval(0.6, 0.8));
    _buttonFade = CurvedAnimation(parent: _contentController, curve: const Interval(0.8, 1));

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
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: ScaleTransition(
          scale: _scale,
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
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF0A2240), Color(0xFF1E3A8A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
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
                              const Icon(Icons.groups, color: Colors.white),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  widget.item['title'] ?? 'Meeting Details',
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
                        FadeTransition(
                          opacity: _timeFade,
                          child:  AppointmentWidget.buildInfoChip(
                            icon: Icons.access_time,
                            text:
                            "${widget.item['timeFrom'] ?? ''} - ${widget.item['timeTo'] ?? ''}",
                          ),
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
                          opacity: _hostFade,
                          child: Text(
                            "Host: ${widget.item['host'] ?? '-'}",
                            style: const TextStyle(
                              fontSize: 15,
                              color: Color(0xFF0A2240),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        FadeTransition(
                          opacity: _descFade,
                          child: Text(
                            "Attendees: ${widget.item['attendees'] ?? '-'}",
                            style: const TextStyle(
                              color: Colors.black87,
                              height: 1.5,
                              fontSize: 14,
                            ),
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
