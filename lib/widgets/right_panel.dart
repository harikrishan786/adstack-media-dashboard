import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class RightPanel extends StatefulWidget {
  const RightPanel({super.key});

  @override
  State<RightPanel> createState() => _RightPanelState();
}

class _RightPanelState extends State<RightPanel> {
  int _selectedDay = 27;
  int _currentMonth = 6;
  int _currentYear = 2026;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1100;

    final content = Container(
      width: isDesktop ? 256 : double.infinity,
      color: AppColors.rightPanelBg,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildEventBanner(),
          const SizedBox(height: 14),
          _buildCalendar(),
          const SizedBox(height: 14),
          _buildBirthdayCard(),
          const SizedBox(height: 12),
          _buildAnniversaryCard(),
          const SizedBox(height: 8),
        ],
      ),
    );

    if (isDesktop) {
      return SizedBox(
        width: 256,
        child: SingleChildScrollView(child: content),
      );
    }
    return content;
  }

  Widget _buildEventBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.rightPanelCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GENERAL',
            style: GoogleFonts.inter(
              color: AppColors.primary,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '10:00 AM TO 7:00 PM',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    final monthNames = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.rightPanelCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  if (_currentMonth == 1) {
                    _currentMonth = 12;
                    _currentYear--;
                  } else {
                    _currentMonth--;
                  }
                }),
                child: const Icon(Icons.chevron_left,
                    color: Colors.white54, size: 18),
              ),
              Text(
                '${monthNames[_currentMonth]} $_currentYear',
                style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700),
              ),
              GestureDetector(
                onTap: () => setState(() {
                  if (_currentMonth == 12) {
                    _currentMonth = 1;
                    _currentYear++;
                  } else {
                    _currentMonth++;
                  }
                }),
                child: const Icon(Icons.chevron_right,
                    color: Colors.white54, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su']
                .map((d) => SizedBox(
                      width: 24,
                      child: Text(
                        d,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                            color: Colors.white38,
                            fontSize: 9,
                            fontWeight: FontWeight.w600),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),
          _buildCalendarGrid(),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDay = DateTime(_currentYear, _currentMonth, 1);
    int startWeekday = firstDay.weekday;
    final daysInMonth = DateTime(_currentYear, _currentMonth + 1, 0).day;

    List<Widget> cells = [];
    for (int i = 1; i < startWeekday; i++) {
      cells.add(const SizedBox(width: 24, height: 24));
    }
    for (int day = 1; day <= daysInMonth; day++) {
      final isSelected = day == _selectedDay;
      final isToday = day == DateTime.now().day &&
          _currentMonth == DateTime.now().month &&
          _currentYear == DateTime.now().year;
      cells.add(GestureDetector(
        onTap: () => setState(() => _selectedDay = day),
        child: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : isToday
                    ? AppColors.primary.withOpacity(0.3)
                    : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$day',
              style: GoogleFonts.inter(
                fontSize: 11,
                color: isSelected ? Colors.white : Colors.white60,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ));
    }

    List<Widget> rows = [];
    for (int i = 0; i < cells.length; i += 7) {
      final end = (i + 7 > cells.length) ? cells.length : i + 7;
      final rowCells = cells.sublist(i, end);
      while (rowCells.length < 7)
        rowCells.add(const SizedBox(width: 24, height: 24));
      rows.add(Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: rowCells),
      ));
    }
    return Column(children: rows);
  }

  Widget _buildBirthdayCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.rightPanelCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.cake_rounded,
                color: AppColors.birthdayAccent, size: 15),
            const SizedBox(width: 6),
            Text('Today Birthday',
                style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700)),
            const Spacer(),
            const Icon(Icons.add, color: Colors.white38, size: 16),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            for (final c in [
              const Color(0xFF6C5CE7),
              const Color(0xFFE17055),
              const Color(0xFF00B894)
            ])
              Container(
                width: 28,
                height: 28,
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: AppColors.rightPanelBg, width: 2)),
                child: const Icon(Icons.person, color: Colors.white, size: 14),
              ),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total',
                style: GoogleFonts.inter(color: Colors.white54, fontSize: 11)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                  color: AppColors.birthdayAccent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8)),
              child: Text('2',
                  style: GoogleFonts.inter(
                      color: AppColors.birthdayAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 13)),
            ),
          ]),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.birthdayAccent.withOpacity(0.15),
                foregroundColor: AppColors.birthdayAccent,
                padding: const EdgeInsets.symmetric(vertical: 7),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: Text('🎂 Birthday Wishing',
                  style: GoogleFonts.inter(
                      fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnniversaryCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.rightPanelCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Icon(Icons.favorite_rounded,
                color: AppColors.anniversaryAccent, size: 15),
            const SizedBox(width: 6),
            Text('Anniversary',
                style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700)),
            const Spacer(),
            const Icon(Icons.add, color: Colors.white38, size: 16),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            for (final c in [
              const Color(0xFF6C5CE7),
              const Color(0xFFFF6B9D),
              const Color(0xFF74B9FF),
              const Color(0xFFFDCB6E)
            ])
              Container(
                width: 26,
                height: 26,
                margin: const EdgeInsets.only(right: 3),
                decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border:
                        Border.all(color: AppColors.rightPanelBg, width: 2)),
                child: const Icon(Icons.person, color: Colors.white, size: 13),
              ),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Total',
                style: GoogleFonts.inter(color: Colors.white54, fontSize: 11)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                  color: AppColors.anniversaryAccent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8)),
              child: Text('3',
                  style: GoogleFonts.inter(
                      color: AppColors.anniversaryAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 13)),
            ),
          ]),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.anniversaryAccent.withOpacity(0.15),
                foregroundColor: AppColors.anniversaryAccent,
                padding: const EdgeInsets.symmetric(vertical: 7),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: Text('💝 Anniversary Wishing',
                  style: GoogleFonts.inter(
                      fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}
