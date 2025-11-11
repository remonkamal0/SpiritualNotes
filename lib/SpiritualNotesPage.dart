import 'package:flutter/material.dart';
import 'dart:io'; // لإغلاق التطبيق
import 'UserAnalyticsPage.dart';

class SpiritualNotesPage extends StatefulWidget {
  const SpiritualNotesPage({super.key});

  @override
  State<SpiritualNotesPage> createState() => _SpiritualNotesPageState();
}

class _SpiritualNotesPageState extends State<SpiritualNotesPage> {
  final String _userName = 'User Name';
  DateTime? _selectedDate;

  final Map<String, bool> _checks = {
    'قداس': false,
    'عشية': false,
    'تسبحة': false,
    'باكر': false,
    'الساعة الثالثة': false,
    'الساعة السادسة': false,
    'الساعة التاسعة': false,
    'الساعة الحادية عشر (الغروب)': false,
    'الساعة الثانية عشر (النوم)': false,
    'نصف الليل': false,
    'الكتاب المقدس': false,
    'كتب اخرى': false,
    'سر التوبة والاعتراف': false,
  };

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F5F7),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF9F5F7),
          elevation: 0,
          title: Column(
            children: [
              Text(
                'النوتة الروحية',
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: isTablet ? 26 : 20,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _userName,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: isTablet ? 16 : 13,
                ),
              ),
              if (_selectedDate != null)
                Text(
                  'التاريخ: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: isTablet ? 14 : 12,
                  ),
                ),
            ],
          ),
          centerTitle: true,
          leading: Padding(
            padding: EdgeInsets.only(right: isTablet ? 20 : 12.0),
            child: IconButton(
              icon: const Icon(Icons.power_settings_new, color: Colors.black87),
              tooltip: 'إغلاق التطبيق',
              onPressed: () {
                // إغلاق التطبيق
                exit(0);
              },
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'اختيار التاريخ',
              icon: Icon(Icons.calendar_month,
                  color: Colors.black87, size: isTablet ? 32 : 24),
              onPressed: _pickDate,
            ),
            // IconButton(
            //   tooltip: 'الرئيسية',
            //   icon: Icon(Icons.home_outlined,
            //       color: Colors.black87, size: isTablet ? 32 : 24),
            //   onPressed: () => Navigator.maybePop(context),
            // ),
            IconButton(
              tooltip: 'تقارير',
              icon: Icon(Icons.bar_chart_outlined,
                  color: Colors.black87, size: isTablet ? 32 : 24),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => UserAnalyticsPage(
                      userName: _userName,
                      checks: Map<String, bool>.from(_checks),
                    ),
                  ),
                );
              },
            ),
            SizedBox(width: isTablet ? 12 : 8),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? 30 : 12.0,
            vertical: isTablet ? 16 : 8,
          ),
          child: ListView(
            children: [
              SectionCard(
                title: 'ليتروجيا',
                color: const Color(0xFFF7D87D),
                isTablet: isTablet,
                children: [
                  _buildCheck('قداس', isTablet),
                  _buildCheck('عشية', isTablet),
                  _buildCheck('تسبحة', isTablet),
                ],
              ),
              SizedBox(height: isTablet ? 24 : 14),
              SectionCard(
                title: 'صلاة',
                color: const Color(0xFF91D7E0),
                isTablet: isTablet,
                children: [
                  _buildCheck('باكر', isTablet),
                  _buildCheck('الساعة الثالثة', isTablet),
                  _buildCheck('الساعة السادسة', isTablet),
                  _buildCheck('الساعة التاسعة', isTablet),
                  _buildCheck('الساعة الحادية عشر (الغروب)', isTablet),
                  _buildCheck('الساعة الثانية عشر (النوم)', isTablet),
                  _buildCheck('نصف الليل', isTablet),
                ],
              ),
              SizedBox(height: isTablet ? 24 : 14),
              SectionCard(
                title: 'قراءات',
                color: const Color(0xFFF7D87D),
                isTablet: isTablet,
                children: [
                  _buildCheck('الكتاب المقدس', isTablet),
                  _buildCheck('كتب اخرى', isTablet),
                ],
              ),
              SizedBox(height: isTablet ? 24 : 14),
              SectionCard(
                title: 'الاسرار',
                color: const Color(0xFFDFFFD6),
                isTablet: isTablet,
                children: [
                  _buildCheck('سر التوبة والاعتراف', isTablet),
                ],
              ),
              SizedBox(height: isTablet ? 30 : 20),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
      locale: const Locale('ar', 'EG'),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  Widget _buildCheck(String label, bool isTablet) {
    return CheckboxListTile(
      value: _checks[label] ?? false,
      onChanged: (val) => setState(() => _checks[label] = val ?? false),
      title: Text(
        label,
        style: TextStyle(fontSize: isTablet ? 20 : 16),
      ),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }
}

class SectionCard extends StatelessWidget {
  final String title;
  final Color color;
  final List<Widget> children;
  final bool isTablet;

  const SectionCard({
    super.key,
    required this.title,
    required this.color,
    required this.children,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isTablet ? 20 : 14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: isTablet ? 10 : 6,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: const Color(0xFFF1E6B3), width: 1),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 24 : 12,
                  vertical: isTablet ? 12 : 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: children,
                ),
              ),
            ),
            Container(
              width: isTablet ? 90 : 70,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(isTablet ? 20 : 14),
                  bottomRight: Radius.circular(isTablet ? 20 : 14),
                ),
              ),
              child: Center(
                child: RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: isTablet ? 20 : 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
