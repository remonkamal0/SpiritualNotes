import 'package:flutter/material.dart';

enum RangeFilter { today, thisWeek, thisMonth, custom }

class UserAnalyticsPage extends StatefulWidget {
  final String userName;
  final Map<String, bool> checks;
  final DateTime? initialDate;

  const UserAnalyticsPage({
    super.key,
    required this.userName,
    required this.checks,
    this.initialDate,
  });

  @override
  State<UserAnalyticsPage> createState() => _UserAnalyticsPageState();
}

class _UserAnalyticsPageState extends State<UserAnalyticsPage> {
  RangeFilter _range = RangeFilter.thisWeek;
  DateTime? _customDate;

  // قائمة المستخدمين (ممكن تتبدل لاحقًا من قاعدة بيانات)
  final List<String> _users = ['مينا', 'مارينا', 'جورج', 'فيرينا', 'بولا'];
  String? _selectedUser;

  @override
  void initState() {
    super.initState();
    // تأكد إن اسم المستخدم الحالي موجود مرة واحدة بس
    if (!_users.contains(widget.userName)) {
      _users.insert(0, widget.userName);
    }
    _selectedUser = widget.userName;
  }

  // مفاتيح التجميع من الشاشة الأساسية
  static const List<String> _prayerKeys = [
    'باكر',
    'الساعة الثالثة',
    'الساعة السادسة',
    'الساعة التاسعة',
    'الساعة الحادية عشر (الغروب)',
    'الساعة الثانية عشر (النوم)',
    'نصف الليل',
  ];

  static const List<String> _readingKeys = [
    'الكتاب المقدس',
    'كتب اخرى',
  ];

  static const List<String> _liturgyKeys = [
    'قداس',
    'عشية',
    'تسبحة',
  ];

  static const List<String> _sacramentKeys = [
    'سر التوبة والاعتراف',
  ];

  // حساب المقاييس من الخريطة
  Map<String, dynamic> get _metricsFromChecks {
    final c = widget.checks;

    // صلاة
    final prayerDone = _prayerKeys.where((k) => (c[k] ?? false)).length;
    final int prayerTotal = _prayerKeys.length;
    final double prayerPercent =
    prayerTotal == 0 ? 0 : prayerDone / prayerTotal;

    // قراءات
    final readingDone = _readingKeys.where((k) => (c[k] ?? false)).length;
    final int readingTotal = _readingKeys.length;
    final double readingPercent =
    readingTotal == 0 ? 0 : readingDone / readingTotal;

    // ليتورجيا
    final liturgyDone = _liturgyKeys.where((k) => (c[k] ?? false)).length;
    final int liturgyTotal = _liturgyKeys.length;
    final double liturgyPercent =
    liturgyTotal == 0 ? 0 : liturgyDone / liturgyTotal;

    // الأسرار
    final sacramentDone = _sacramentKeys.where((k) => (c[k] ?? false)).length;
    final int sacramentTotal = _sacramentKeys.length;
    final double sacramentPercent =
    sacramentTotal == 0 ? 0 : sacramentDone / sacramentTotal;

    // تفصيل القراءات
    final int dailyReadingDone = (c['الكتاب المقدس'] ?? false) ? 1 : 0;
    const int dailyReadingTotal = 1;

    final int weeklyReflectionDone = (c['كتب اخرى'] ?? false) ? 1 : 0;
    const int weeklyReflectionTotal = 1;

    return {
      'prayerPercent': prayerPercent.clamp(0, 1),
      'prayerDone': prayerDone,
      'prayerTotal': prayerTotal,
      'readingPercent': readingPercent.clamp(0, 1),
      'readingDone': readingDone,
      'readingTotal': readingTotal,
      'dailyReadDone': dailyReadingDone,
      'dailyReadTotal': dailyReadingTotal,
      'weeklyReflectionDone': weeklyReflectionDone,
      'weeklyReflectionTotal': weeklyReflectionTotal,
      'liturgyPercent': liturgyPercent.clamp(0, 1),
      'liturgyDone': liturgyDone,
      'liturgyTotal': liturgyTotal,
      'sacramentPercent': sacramentPercent.clamp(0, 1),
      'sacramentDone': sacramentDone,
      'sacramentTotal': sacramentTotal,
    };
  }

  Future<void> _pickCustomDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _customDate ?? widget.initialDate ?? now,
      firstDate: DateTime(now.year - 3),
      lastDate: DateTime(now.year + 3),
      helpText: 'اختَر تاريخًا معيّنًا',
      confirmText: 'تم',
      cancelText: 'إلغاء',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF4A90E2),
              brightness: Theme.of(context).brightness,
            ),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          ),
        );
      },
    );
    if (picked != null) {
      setState(() {
        _range = RangeFilter.custom;
        _customDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final sz = MediaQuery.of(context).size;
    final isTablet = sz.width > 600;

    final m = _metricsFromChecks;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F9FC),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color(0xFFF6F9FC),
          centerTitle: true,
          title: const Text(
            'إحصائيات المستخدم',
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w700,
              fontSize: 22,
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ اختيار المستخدم
              Row(
                children: [
                  const Text(
                    'المستخدم:',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border:
                        Border.all(color: const Color(0xFFE3EAF2), width: 1),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: _selectedUser,
                          icon: const Icon(Icons.arrow_drop_down),
                          items: _users.map((name) {
                            return DropdownMenuItem(
                              value: name,
                              child: Text(
                                name,
                                style:
                                const TextStyle(color: Colors.black87),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedUser = value;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ✅ الفلاتر الزمنية
              _HeaderFilterBar(
                range: _range,
                onRangeChanged: (r) => setState(() => _range = r),
                onPickCustomDate: _pickCustomDate,
                customDate: _customDate,
                isTablet: isTablet,
              ),
              const SizedBox(height: 20),

              // 🔸 كارت الليتورجيا
              _AnalyticsCard(
                title: 'الليتورجيا',
                percent: m['liturgyPercent'],
                subtitle:
                'معدل الإكمال\n${(m['liturgyPercent'] * 100).toStringAsFixed(0)}٪',
                trailing:
                '${m['liturgyDone']} من ${m['liturgyTotal']} بنود مُكتملة',
                isTablet: isTablet,
                backgroundColor: const Color(0xFFF7D87D),
                child: Column(
                  children: _liturgyKeys.map((k) {
                    final done = (widget.checks[k] ?? false) ? 1 : 0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: _ProgressRow(
                        label: k,
                        done: done,
                        total: 1,
                        isTablet: isTablet,
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),

              // 🔸 كارت الصلاة
              _AnalyticsCard(
                title: 'الصلاة',
                percent: m['prayerPercent'],
                subtitle:
                'معدل الإكمال\n${(m['prayerPercent'] * 100).toStringAsFixed(0)}٪',
                trailing:
                '${m['prayerDone']} من ${m['prayerTotal']} صلوات مُكتملة',
                isTablet: isTablet,
                backgroundColor: const Color(0xFF91D7E0),
              ),
              const SizedBox(height: 16),

              // 🔸 كارت القراءات
              _AnalyticsCard(
                title: 'القراءات',
                percent: m['readingPercent'],
                subtitle:
                'معدل الإكمال\n${(m['readingPercent'] * 100).toStringAsFixed(0)}٪',
                trailing:
                '${m['readingDone']} من ${m['readingTotal']} بنود مُكتملة',
                isTablet: isTablet,
                backgroundColor: const Color(0xFFF7D87D),
                child: Column(
                  children: [
                    _ProgressRow(
                      label: 'قراءة يومية',
                      done: m['dailyReadDone'],
                      total: m['dailyReadTotal'],
                      isTablet: isTablet,
                    ),
                    const SizedBox(height: 12),
                    _ProgressRow(
                      label: 'تأمل أسبوعي',
                      done: m['weeklyReflectionDone'],
                      total: m['weeklyReflectionTotal'],
                      isTablet: isTablet,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 🔸 كارت الأسرار
              _AnalyticsCard(
                title: 'الأسرار',
                percent: m['sacramentPercent'],
                subtitle:
                'معدل الإكمال\n${(m['sacramentPercent'] * 100).toStringAsFixed(0)}٪',
                trailing:
                '${m['sacramentDone']} من ${m['sacramentTotal']} أسرار مُكتملة',
                isTablet: isTablet,
                backgroundColor: const Color(0xFFDFFFD6),
                child: Column(
                  children: _sacramentKeys.map((k) {
                    final done = (widget.checks[k] ?? false) ? 1 : 0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: _ProgressRow(
                        label: k,
                        done: done,
                        total: 1,
                        isTablet: isTablet,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ------------------ الأجزاء الداخلية ------------------ */

class _HeaderFilterBar extends StatelessWidget {
  final RangeFilter range;
  final ValueChanged<RangeFilter> onRangeChanged;
  final VoidCallback onPickCustomDate;
  final DateTime? customDate;
  final bool isTablet;

  const _HeaderFilterBar({
    required this.range,
    required this.onRangeChanged,
    required this.onPickCustomDate,
    required this.customDate,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _RangeChip(
          label: 'اليوم',
          selected: range == RangeFilter.today,
          onSelected: (_) => onRangeChanged(RangeFilter.today),
        ),
        _RangeChip(
          label: 'هذا الأسبوع',
          selected: range == RangeFilter.thisWeek,
          onSelected: (_) => onRangeChanged(RangeFilter.thisWeek),
        ),
        _RangeChip(
          label: 'هذا الشهر',
          selected: range == RangeFilter.thisMonth,
          onSelected: (_) => onRangeChanged(RangeFilter.thisMonth),
        ),
        ChoiceChip(
          label: Text(
            customDate == null
                ? 'تاريخ مُحدد'
                : 'تاريخ: ${_fmtDate(customDate!)}',
            style: TextStyle(
              color:
              range == RangeFilter.custom ? Colors.white : Colors.black87,
            ),
          ),
          selected: range == RangeFilter.custom,
          selectedColor: const Color(0xFF4A90E2),
          backgroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFFE3EAF2)),
          onSelected: (_) => onPickCustomDate(),
          labelPadding: EdgeInsets.symmetric(horizontal: isTablet ? 14 : 10),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ],
    );
  }

  String _fmtDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

class _RangeChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  const _RangeChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(color: selected ? Colors.white : Colors.black87),
      ),
      selected: selected,
      selectedColor: const Color(0xFF4A90E2),
      backgroundColor: Colors.white,
      side: const BorderSide(color: Color(0xFFE3EAF2)),
      onSelected: onSelected,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}

class _AnalyticsCard extends StatelessWidget {
  final String title;
  final double percent;
  final String subtitle;
  final String trailing;
  final bool isTablet;
  final Widget? child;
  final Color? backgroundColor;

  const _AnalyticsCard({
    required this.title,
    required this.percent,
    required this.subtitle,
    required this.trailing,
    required this.isTablet,
    this.child,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      isTablet: isTablet,
      backgroundColor: backgroundColor ?? Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style:
            TextStyle(fontWeight: FontWeight.w700, fontSize: isTablet ? 20 : 18),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.black87,
                    height: 1.4,
                    fontSize: isTablet ? 16 : 14,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  trailing,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    color: Colors.grey[700],
                    height: 1.4,
                    fontSize: isTablet ? 15 : 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: percent.clamp(0, 1),
              minHeight: isTablet ? 10 : 8,
              backgroundColor: const Color(0xFFE7EEF6),
            ),
          ),
          if (child != null) ...[
            const SizedBox(height: 14),
            child!,
          ],
        ],
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final int done;
  final int total;
  final bool isTablet;

  const _ProgressRow({
    required this.label,
    required this.done,
    required this.total,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final v = total == 0 ? 0.0 : (done / total);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style:
                TextStyle(fontWeight: FontWeight.w600, fontSize: isTablet ? 16 : 14),
              ),
            ),
            Text(
              '$done/$total',
              style: TextStyle(color: Colors.grey[700], fontSize: isTablet ? 15 : 13),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: v.clamp(0, 1),
            minHeight: isTablet ? 8 : 6,
            backgroundColor: const Color(0xFFE7EEF6),
          ),
        ),
      ],
    );
  }
}

class _CardShell extends StatelessWidget {
  final Widget child;
  final bool isTablet;
  final Color backgroundColor;

  const _CardShell({
    required this.child,
    required this.isTablet,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 18 : 14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(isTablet ? 16 : 12),
        border: Border.all(color: const Color(0xFFE3EAF2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: child,
    );
  }
}
