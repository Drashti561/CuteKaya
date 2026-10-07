
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color navy = Color(0xFF0B1B2B);
const Color green = Color(0xFF4A5D3A);
const Color cream = Color(0xFFFAF6F4);
const Color greyBg = Color(0xFFF3F4F6);
const Color mint = Color(0xFFDDF0D8);
const Color danger = Color(0xFFC62828);

TextStyle serif(
  double s, {
  Color c = navy,
  FontWeight w = FontWeight.w700,
  bool italic = false,
}) {
  return GoogleFonts.playfairDisplay(
    fontSize: s,
    color: c,
    fontWeight: w,
    fontStyle: italic ? FontStyle.italic : FontStyle.normal,
  );
}

TextStyle label([
  Color c = Colors.black54,
]) {
  return GoogleFonts.inter(
    fontSize: 11,
    letterSpacing: 1.1,
    fontWeight: FontWeight.w600,
    color: c,
  );
}

TextStyle body([
  double s = 14,
  Color c = Colors.black87,
  FontWeight w = FontWeight.w400,
]) {
  return GoogleFonts.inter(
    fontSize: s,
    color: c,
    fontWeight: w,
  );
}

/// Scrollable page with serif title + optional subtitle.
class PageBody extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> children;

  const PageBody({
    super.key,
    required this.title,
    this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 520,
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            20,
            20,
            20,
            100,
          ),
          children: [
            Text(
              title,
              style: serif(30),
            ),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(
                  top: 8,
                ),
                child: Text(
                  subtitle!,
                  style: body(
                    14,
                    Colors.black54,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

class Box extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color? border;
  final EdgeInsets pad;

  const Box({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.border,
    this.pad = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 14,
      ),
      padding: pad,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: border ?? Colors.black12,
        ),
      ),
      child: child,
    );
  }
}

class Pill extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;

  const Pill(
    this.text, {
    super.key,
    this.bg = mint,
    this.fg = green,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text.toUpperCase(),
        style: label(fg).copyWith(
          fontSize: 10,
        ),
      ),
    );
  }
}

class Btn extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool outline;
  final Color color;

  const Btn(
    this.text, {
    super.key,
    this.icon,
    this.onTap,
    this.outline = false,
    this.color = navy,
  });

  @override
  Widget build(BuildContext context) {
    final Color fg = outline ? color : Colors.white;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 12,
      ),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: TextButton.icon(
          onPressed: onTap,
          icon: icon == null
              ? const SizedBox.shrink()
              : Icon(
                  icon,
                  size: 18,
                  color: fg,
                ),
          label: Text(
            text.toUpperCase(),
            style: label(fg).copyWith(
              fontSize: 13,
            ),
          ),
          style: TextButton.styleFrom(
            backgroundColor: outline ? Colors.white : color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(
                color: outline ? color : Colors.transparent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Field extends StatelessWidget {
  final String label_;
  final String? hint;
  final String? initial;
  final int lines;
  final bool obscure;
  final IconData? icon;
  final TextEditingController? controller;

  const Field(
    this.label_, {
    super.key,
    this.hint,
    this.initial,
    this.lines = 1,
    this.obscure = false,
    this.icon,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label_.toUpperCase(),
            style: label(),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: controller,
            initialValue: controller == null ? initial : null,
            maxLines: obscure ? 1 : lines,
            obscureText: obscure,
            decoration: InputDecoration(
              hintText: hint,
              suffixIcon: icon == null
                  ? null
                  : Icon(
                      icon,
                      size: 18,
                    ),
              filled: true,
              fillColor: greyBg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: navy,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Single-select chip row.
class Chips extends StatefulWidget {
  final List<String> items;
  final ValueChanged<String>? onChanged;

  const Chips(
    this.items, {
    super.key,
    this.onChanged,
  });

  @override
  State<Chips> createState() => _ChipsState();
}

class _ChipsState extends State<Chips> {
  int sel = 0;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (int i = 0; i < widget.items.length; i++)
          GestureDetector(
            onTap: () {
              setState(() {
                sel = i;
              });

              widget.onChanged?.call(
                widget.items[i],
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 9,
              ),
              decoration: BoxDecoration(
                color: sel == i ? navy : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.black26,
                ),
              ),
              child: Text(
                widget.items[i],
                style: body(
                  13,
                  sel == i ? Colors.white : Colors.black87,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class SectionRow extends StatelessWidget {
  final String title;
  final String action;

  const SectionRow(
    this.title, [
    this.action = '',
  ]) : super();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 8,
        bottom: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: serif(22),
          ),
          if (action.isNotEmpty)
            Text(
              action.toUpperCase(),
              style: label(),
            ),
        ],
      ),
    );
  }
}

