import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';

class CallSimulatorScreen extends StatefulWidget {
  final String listName;

  const CallSimulatorScreen({
    super.key,
    this.listName = 'Sample Demo Leads List',
  });

  @override
  State<CallSimulatorScreen> createState() => _CallSimulatorScreenState();
}

class _CallSimulatorScreenState extends State<CallSimulatorScreen> {
  int _currentLeadIndex = 0;
  int _callSeconds = 0;
  Timer? _callTimer;
  bool _isMuted = false;
  bool _isSpeaker = false;
  String _selectedDisposition = '';
  String _status = 'Dialing...'; // Dialing, Connected, Ended

  final List<Map<String, String>> _sampleLeads = [
    {'name': 'Rajesh Kumar', 'phone': '+91 9876543210', 'company': 'Tech Corp'},
    {'name': 'Priya Sharma', 'phone': '+91 9812345678', 'company': 'Global Media'},
    {'name': 'Amit Patel', 'phone': '+91 9988776655', 'company': 'Innovate Inc'},
    {'name': 'Sneha Reddy', 'phone': '+91 9765432109', 'company': 'Apex Logistics'},
    {'name': 'Vikram Singh', 'phone': '+91 9654321098', 'company': 'Zenith Solutions'},
  ];

  @override
  void initState() {
    super.initState();
    _startCallSimulation();
  }

  void _startCallSimulation() {
    setState(() {
      _status = 'Dialing...';
      _callSeconds = 0;
      _selectedDisposition = '';
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _status = 'Connected';
        });
        _startTimer();
      }
    });
  }

  void _startTimer() {
    _callTimer?.cancel();
    _callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _callSeconds++;
        });
      }
    });
  }

  @override
  void dispose() {
    _callTimer?.cancel();
    super.dispose();
  }

  String _formatDuration(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _nextCall() {
    _callTimer?.cancel();
    if (_currentLeadIndex < _sampleLeads.length - 1) {
      setState(() {
        _currentLeadIndex++;
      });
      _startCallSimulation();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Auto dialer campaign completed!')),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final lead = _sampleLeads[_currentLeadIndex];

    return Scaffold(
      backgroundColor: colors.navy,
      appBar: AppBar(
        backgroundColor: colors.navy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          widget.listName,
          style: AppTextStyles.titleMedium(Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => context.pop(),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              // Lead Counter Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Lead ${_currentLeadIndex + 1} of ${_sampleLeads.length}',
                  style: AppTextStyles.bodySmall(Colors.white).copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const Spacer(),

              // Animated Calling Avatar
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: colors.primary.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                  )
                      .animate(onPlay: (c) => c.repeat(reverse: true))
                      .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.2, 1.2), duration: const Duration(seconds: 1)),
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: colors.primary,
                    child: Text(
                      lead['name']![0],
                      style: AppTextStyles.displayLarge(Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Lead Name & Details
              Text(
                lead['name']!,
                style: AppTextStyles.headlineMedium(Colors.white),
              ),
              const SizedBox(height: 4),
              Text(
                '${lead['phone']} • ${lead['company']}',
                style: AppTextStyles.bodyMedium(Colors.white70),
              ),
              const SizedBox(height: 12),

              // Call Status / Timer Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: _status == 'Connected' ? colors.success.withOpacity(0.2) : colors.warning.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _status == 'Connected' ? colors.success : colors.warning,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _status == 'Connected' ? 'In Call (${_formatDuration(_callSeconds)})' : _status,
                      style: AppTextStyles.bodyMedium(
                        _status == 'Connected' ? colors.success : colors.warning,
                      ).copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // In-Call Action Toggles (Mute / Speaker)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCallActionCircle(
                    icon: _isMuted ? Icons.mic_off : Icons.mic,
                    label: 'Mute',
                    isActive: _isMuted,
                    onTap: () {
                      setState(() {
                        _isMuted = !_isMuted;
                      });
                    },
                  ),
                  _buildCallActionCircle(
                    icon: _isSpeaker ? Icons.volume_up : Icons.volume_down,
                    label: 'Speaker',
                    isActive: _isSpeaker,
                    onTap: () {
                      setState(() {
                        _isSpeaker = !_isSpeaker;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Lead Disposition / Feedback Selection
              Text(
                'Call Outcome / Tag:',
                style: AppTextStyles.bodySmall(Colors.white70),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTagChip('Interested', colors.success),
                  const SizedBox(width: 8),
                  _buildTagChip('Callback', colors.warning),
                  const SizedBox(width: 8),
                  _buildTagChip('Not Interested', colors.error),
                ],
              ),
              const SizedBox(height: 28),

              // Next / End Call Button
              AppButton(
                text: _currentLeadIndex < _sampleLeads.length - 1 ? 'Next Lead ➔' : 'Complete Campaign',
                onPressed: _nextCall,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCallActionCircle({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isActive ? colors.primary : Colors.white12,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 6),
          Text(label, style: AppTextStyles.bodySmall(Colors.white70)),
        ],
      ),
    );
  }

  Widget _buildTagChip(String label, Color color) {
    final isSelected = _selectedDisposition == label;

    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      selected: isSelected,
      selectedColor: color,
      backgroundColor: Colors.white10,
      onSelected: (val) {
        setState(() {
          _selectedDisposition = val ? label : '';
        });
      },
    );
  }
}
