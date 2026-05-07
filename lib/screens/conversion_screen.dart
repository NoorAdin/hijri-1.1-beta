import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/date_conversion_provider.dart';
import '../widgets/common_widgets.dart';

/// Main screen for date conversion between Hijri and Gregorian.
class ConversionScreen extends StatefulWidget {
  const ConversionScreen({super.key});

  @override
  State<ConversionScreen> createState() => _ConversionScreenState();
}

class _ConversionScreenState extends State<ConversionScreen> {
  final _dayController = TextEditingController();
  final _monthController = TextEditingController();
  final _yearController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load current date on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DateConversionProvider>().loadCurrentDate();
    });
  }

  @override
  void dispose() {
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _updateControllers(DateConversionProvider provider) {
    _dayController.text = provider.inputDay.toString();
    _monthController.text = provider.inputMonth.toString();
    _yearController.text = provider.inputYear.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Date Converter',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            tooltip: 'Use Today\'s Date',
            onPressed: () {
              context.read<DateConversionProvider>().loadCurrentDate();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<DateConversionProvider>(
          builder: (context, provider, _) {
            // Update controllers when provider changes
            _updateControllers(provider);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Conversion direction toggle
                  _buildDirectionToggle(provider),
                  const SizedBox(height: 24),

                  // Date input section
                  _buildDateInputSection(provider),
                  const SizedBox(height: 16),

                  // Error message
                  if (provider.errorMessage != null) ...[
                    ErrorMessage(message: provider.errorMessage!),
                    const SizedBox(height: 16),
                  ],

                  // Convert button
                  ConvertButton(
                    isLoading: provider.isLoading,
                    onPressed: () => provider.convert(),
                  ),
                  const SizedBox(height: 24),

                  // Result section
                  if (provider.conversionResult != null)
                    _buildResultSection(provider),

                  const SizedBox(height: 20),

                  // Reset button
                  TextButton.icon(
                    onPressed: () => provider.reset(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDirectionToggle(DateConversionProvider provider) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildToggleButton(
              label: 'Hijri → Gregorian',
              isSelected: provider.isFromHijri,
              onTap: () => provider.setConversionDirection(true),
            ),
          ),
          Expanded(
            child: _buildToggleButton(
              label: 'Gregorian → Hijri',
              isSelected: !provider.isFromHijri,
              onTap: () => provider.setConversionDirection(false),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).primaryColor
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Theme.of(context).primaryColor.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ],
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[700],
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildDateInputSection(DateConversionProvider provider) {
    final isHijri = provider.isFromHijri;
    final monthNames = isHijri
        ? provider.hijriMonthNames
        : provider.gregorianMonthNames;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isHijri ? 'Enter Hijri Date' : 'Enter Gregorian Date',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),

            // Day and Month row
            Row(
              children: [
                // Day field
                Expanded(
                  child: _buildNumberField(
                    label: 'Day',
                    controller: _dayController,
                    maxValue: 30,
                    onChanged: (value) => provider.setDay(value),
                  ),
                ),
                const SizedBox(width: 12),

                // Month dropdown
                Expanded(
                  child: _buildMonthDropdown(
                    label: 'Month',
                    value: provider.inputMonth,
                    monthNames: monthNames,
                    onChanged: (value) => provider.setMonth(value),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Year field
            _buildNumberField(
              label: 'Year',
              controller: _yearController,
              maxValue: 1500,
              suffix: isHijri ? 'AH' : 'CE',
              onChanged: (value) => provider.setYear(value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberField({
    required String label,
    required TextEditingController controller,
    required int maxValue,
    required ValueChanged<int> onChanged,
    String? suffix,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              suffixText: suffix,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
            onChanged: (text) {
              final parsed = int.tryParse(text);
              if (parsed != null && parsed >= 1 && parsed <= maxValue) {
                onChanged(parsed);
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMonthDropdown({
    required String label,
    required int value,
    required List<String> monthNames,
    required ValueChanged<int> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: value.clamp(1, monthNames.length),
              isExpanded: true,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              borderRadius: BorderRadius.circular(12),
              items: List.generate(
                monthNames.length,
                (index) => DropdownMenuItem<int>(
                  value: index + 1,
                  child: Text(
                    monthNames[index],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              onChanged: (newValue) {
                if (newValue != null) {
                  onChanged(newValue);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultSection(DateConversionProvider provider) {
    final result = provider.conversionResult!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Converted Date',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),

        // Hijri result
        ResultCard(
          title: 'Hijri Date',
          dateString: result.hijri.formatted,
          backgroundColor: const Color(0xFF1B5E20),
          textColor: Colors.white,
          icon: Icons.calendar_month,
        ),
        const SizedBox(height: 12),

        // Gregorian result
        ResultCard(
          title: 'Gregorian Date',
          dateString: result.gregorian.formatted,
          backgroundColor: const Color(0xFF1565C0),
          textColor: Colors.white,
          icon: Icons.calendar_today,
        ),
        const SizedBox(height: 12),

        // Copy button
        OutlinedButton.icon(
          onPressed: () {
            final text =
                'Hijri: ${result.hijri.formatted}\nGregorian: ${result.gregorian.formatted}';
            Clipboard.setData(ClipboardData(text: text));
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Dates copied to clipboard'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          icon: const Icon(Icons.copy),
          label: const Text('Copy to Clipboard'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ],
    );
  }
}