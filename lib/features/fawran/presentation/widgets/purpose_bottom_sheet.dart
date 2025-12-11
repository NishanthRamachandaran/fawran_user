import 'package:fawran_user/features/fawran/presentation/controller/beneficiary_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fawran_user/features/fawran/constants/colors.dart';

class PurposeItem {
  final String id;
  final String title;

  PurposeItem({
    required this.id,
    required this.title,
  });
}

final purposesProvider = Provider<List<PurposeItem>>((ref) => [
      PurposeItem(id: 'p1', title: 'E-Payment'),
      PurposeItem(id: 'p2', title: 'Person to Person Payment'),
      PurposeItem(id: 'p3', title: 'Government Payment'),
      PurposeItem(id: 'p4', title: 'Salary Payment'),
      PurposeItem(id: 'p5', title: 'Other Payment'),
    ]);

final purposesSearchProvider =
    StateNotifierProvider<SearchNotifier<PurposeItem>, List<PurposeItem>>(
        (ref) {
  final list = ref.read(purposesProvider);
  return SearchNotifier<PurposeItem>(list, (p) => p.title);
});

Future<T?> showPurposeBottomSheet<T>(BuildContext context) {
  final mq = MediaQuery.of(context);
  final w = mq.size.width;
  final h = mq.size.height;

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: DefaultColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(w * 0.04)),
    ),
    builder: (ctx) {
      return FractionallySizedBox(
        heightFactor: 0.50,
        child: _PurposeBottomSheetContent(w: w, h: h),
      );
    },
  );
}

class _PurposeBottomSheetContent extends ConsumerStatefulWidget {
  final double w;
  final double h;

  const _PurposeBottomSheetContent({required this.w, required this.h});

  @override
  ConsumerState<_PurposeBottomSheetContent> createState() =>
      _PurposeBottomSheetContentState();
}

class _PurposeBottomSheetContentState
    extends ConsumerState<_PurposeBottomSheetContent> {
  @override
  Widget build(BuildContext context) {
    final w = widget.w;
    final h = widget.h;

    final items = ref.watch(purposesSearchProvider);
    final contentWidth = w * 0.94;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(w * 0.045, h * 0.015, w * 0.02, h * 0.03),
        child: SizedBox(
          width: contentWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PurposeHeader(handleWidth: w * 0.12, w: w, h: h),

              SizedBox(height: h * 0.020),

              Center(
                child: _PurposeSearchField(
                  onSearch: (v) =>
                      ref.read(purposesSearchProvider.notifier).search(v),
                  w: w,
                  h: h,
                ),
              ),

              SizedBox(height: h * 0.015),

              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(w * 0.02),
                  child: ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, color: DefaultColors.grayE6),
                    itemBuilder: (context, i) {
                      final PurposeItem p = items[i];

                      return ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: w * 0.02,
                        ),
                        title: Text(
                          p.title,
                          style: GoogleFonts.poppins(
                            fontSize: w * 0.038,
                            fontWeight: FontWeight.w500,
                            color: DefaultColors.black,
                          ),
                        ),
                        trailing: Icon(
                          Icons.chevron_right,
                          size: w * 0.06,
                          color: DefaultColors.black,
                        ),
                        onTap: () => Navigator.pop(context, p),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PurposeHeader extends StatelessWidget {
  final double handleWidth;
  final double w;
  final double h;

  const _PurposeHeader({
    required this.handleWidth,
    required this.w,
    required this.h,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: handleWidth,
            height: h * 0.006,
            decoration: BoxDecoration(
              color: DefaultColors.grayE6,
              borderRadius: BorderRadius.circular(w * 0.01),
            ),
          ),
        ),
        SizedBox(height: h * 0.018),
        Text(
          'Select Purpose',
          style: GoogleFonts.poppins(
            fontSize: w * 0.06,
            fontWeight: FontWeight.w600,
            color: DefaultColors.black,
          ),
        ),
      ],
    );
  }
}

class _PurposeSearchField extends StatelessWidget {
  final ValueChanged<String> onSearch;
  final double w;
  final double h;

  const _PurposeSearchField({
    required this.onSearch,
    required this.w,
    required this.h,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: w * 0.90,
      height: h * 0.055,
      decoration: BoxDecoration(
        color: DefaultColors.whiteFA,
        borderRadius: BorderRadius.circular(h * 0.04),
        border: Border.all(color: DefaultColors.grey_05),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          TextField(
            onChanged: onSearch,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: w * 0.038,
              color: DefaultColors.black24,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: 'Type to Search',
              hintStyle: GoogleFonts.poppins(
                fontSize: w * 0.038,
                color: DefaultColors.gray82,
              ),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          Positioned(
            left: w * 0.25,
            child: Icon(
              Icons.search,
              size: w * 0.045,
              color: DefaultColors.gray82,
            ),
          ),
        ],
      ),
    );
  }
}