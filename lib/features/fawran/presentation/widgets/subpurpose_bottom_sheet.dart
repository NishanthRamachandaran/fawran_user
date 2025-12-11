import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fawran_user/features/fawran/constants/colors.dart';

class SubpurposeModel {
  final String id;
  final String title;

  SubpurposeModel({
    required this.id,
    required this.title,
  });
}

class SubpurposeSearchNotifier extends StateNotifier<List<SubpurposeModel>> {
  final List<SubpurposeModel> _original;

  SubpurposeSearchNotifier(this._original) : super(_original);

  void search(String query) {
    if (query.trim().isEmpty) {
      state = _original;
      return;
    }

    final low = query.toLowerCase();
    state =
        _original.where((e) => e.title.toLowerCase().contains(low)).toList();
  }
}

final subpurposeListProvider = Provider<List<SubpurposeModel>>((ref) {
  return [
    SubpurposeModel(id: "s1", title: "Sub-Purpose 1"),
    SubpurposeModel(id: "s2", title: "Sub-Purpose 2"),
    SubpurposeModel(id: "s3", title: "Sub-Purpose 3"),
    SubpurposeModel(id: "s4", title: "Sub-Purpose 4"),
    SubpurposeModel(id: "s5", title: "Sub-Purpose 5"),
    SubpurposeModel(id: "s6", title: "Sub-Purpose 6"),
  ];
});

final subpurposeSearchProvider =
    StateNotifierProvider<SubpurposeSearchNotifier, List<SubpurposeModel>>(
        (ref) {
  final data = ref.read(subpurposeListProvider);
  return SubpurposeSearchNotifier(data);
});

Future<T?> showSubPurposeBottomSheet<T>(BuildContext context) {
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
        heightFactor: 0.55,
        child: _SubPurposeContent(w: w, h: h),
      );
    },
  );
}

class _SubPurposeContent extends ConsumerStatefulWidget {
  final double w;
  final double h;

  const _SubPurposeContent({required this.w, required this.h});

  @override
  ConsumerState<_SubPurposeContent> createState() =>
      _SubPurposeContentState();
}

class _SubPurposeContentState extends ConsumerState<_SubPurposeContent> {
  final TextEditingController _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.w;
    final h = widget.h;

    final contentWidth = w * 0.94;
    final searchHeight = h * 0.065;

    final subpurposeList = ref.watch(subpurposeSearchProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(w * 0.045, h * 0.015, w * 0.02, h * 0.03),
        child: SizedBox(
          width: contentWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SubpurposeHeader(handleWidth: w * 0.12, w: w, h: h),

              SizedBox(height: h * 0.020),

              Container(
                height: searchHeight,
                width: contentWidth,
                decoration: BoxDecoration(
                  color: DefaultColors.whiteF3,
                  borderRadius: BorderRadius.circular(h * 0.04),
                  border: Border.all(color: DefaultColors.grayMedBase),
                ),
                child: SizedBox(
                  width: contentWidth,
                  height: searchHeight,
                  child: _SubpurposeSearchField(
                    onSearch: (v) {
                      ref.read(subpurposeSearchProvider.notifier).search(v);
                    },
                    controller: _ctrl,
                    w: w,
                  ),
                ),
              ),

              SizedBox(height: h * 0.012),

              Expanded(
                child: _SubpurposeList(items: subpurposeList, w: w, h: h),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubpurposeHeader extends StatelessWidget {
  final double handleWidth;
  final double w;
  final double h;

  const _SubpurposeHeader({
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
        Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(
                Icons.arrow_back_ios_new,
                size: w * 0.045,
                color: DefaultColors.black,
              ),
            ),
            SizedBox(width: w * 0.02),
            Text(
              'Government Payment',
              style: GoogleFonts.poppins(
                fontSize: w * 0.054,
                fontWeight: FontWeight.w600,
                color: DefaultColors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SubpurposeSearchField extends StatelessWidget {
  final Function(String) onSearch;
  final TextEditingController controller;
  final double w;

  const _SubpurposeSearchField({
    required this.onSearch,
    required this.controller,
    required this.w,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        TextField(
          controller: controller,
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
          left: w * 0.27,
          child: Icon(
            Icons.search,
            size: w * 0.045,
            color: DefaultColors.gray82,
          ),
        ),
      ],
    );
  }
}

class _SubpurposeList extends StatelessWidget {
  final List<SubpurposeModel> items;
  final double w;
  final double h;

  const _SubpurposeList({
    required this.items,
    required this.w,
    required this.h,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) =>
          const Divider(height: 1, color: DefaultColors.grayE6),
      itemBuilder: (_, i) {
        final item = items[i];
        return ListTile(
          contentPadding: EdgeInsets.symmetric(
            horizontal: w * 0.01,
          ),
          title: Text(
            item.title,
            style: GoogleFonts.poppins(
              fontSize: w * 0.038,
              fontWeight: FontWeight.w500,
              color: DefaultColors.black,
            ),
          ),
          onTap: () => Navigator.pop(context, item),
        );
      },
    );
  }
}