import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/get_visit_by_id_cubit/get_visit_by_id_cubit.dart';
import 'package:taskmen/features/checkin_visit/presentation/view/checkout_visit_form_view.dart';
import 'package:taskmen/features/detail_planning/presentation/widgets/text_row_widget.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../app/widgets/custom_appbar.dart';
import '../../../../app/widgets/primary_button.dart';
import '../../../../app/themes/color.dart';
import '../../../../core/utils/global_definition.dart';
import '../../../checkin_visit/presentation/view/checkin_visit_view.dart';

class DetailVisitView extends StatelessWidget {
  final int id;
  final bool isFromAssignment;
  final bool withEdit;

  const DetailVisitView({super.key, required this.id, this.isFromAssignment = false, this.withEdit = false});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<GetVisitByIdCubit>()..getVisitById(id: id),
        ),
      ],
      child: DetailVisitPage(
        id: id,
        isFromAssignment: isFromAssignment,
        withEdit: withEdit,
      ),
    );
  }
}

class DetailVisitPage extends StatefulWidget {
  final int id;
  final bool isFromAssignment;
  final bool withEdit;

  const DetailVisitPage({super.key, required this.id, this.isFromAssignment = false, this.withEdit = false});

  @override
  State<DetailVisitPage> createState() => _DetailVisitPageState();
}

class _DetailVisitPageState extends State<DetailVisitPage> {
  bool isSupervisorJoined = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 24.h),
        child: actionButtonWidget(),
      ),
      appBar: customAppBar(
        title: widget.isFromAssignment ? 'Rincian Tugas' : 'Rincian Kunjungan',
        automaticallyImplyLeading: true,
        actionIcons: [
          if (widget.withEdit)
            BlocBuilder<GetVisitByIdCubit, GetVisitByIdState>(builder: (context, state) {
              if (state is GetVisitByIdSuccess) {
                return IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CheckOutVisitFormView(
                            id: state.data?.assignmentId ?? 0,
                            isEdit: true,
                          ),
                        ));
                  },
                  icon: Icon(Icons.edit),
                );
              }

              return const SizedBox.shrink();
            })
        ],
      ),
      body: ListView(
        children: [
          detailVisitBuilder(),
        ],
      ),
    );
  }

  Widget actionButtonWidget() {
    return PrimaryButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: ((context) => widget.isFromAssignment
                      ? CheckOutVisitFormView(
                          id: widget.id,
                          isEdit: true,
                        )
                      : CheckinVisitView(
                          visitId: widget.id,
                        ))));
        },
        title: widget.isFromAssignment ? 'Edit Kunjungan' : 'Mulai Kunjungan');
  }

  Widget detailVisitBuilder() {
    return BlocBuilder<GetVisitByIdCubit, GetVisitByIdState>(
      builder: (context, state) {
        switch (state) {
          case GetVisitByIdFailed():
            {
              return Center(
                child: Text(state.error.message),
              );
            }
          case GetVisitByIdSuccess():
            {
              final data = state.data?.assignment;

              final products = data?.products?.map((e) => e.name).toString().replaceAll(RegExp(r'[()]'), '');

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(children: [
                  SizedBox(
                    height: 24.h,
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: kWhite, borderRadius: kBorderRadius),
                    child: Column(
                      children: [
                        TextRowWidget(
                          title: 'Pelanggan',
                          trailing: data?.customer?.name,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        TextRowWidget(
                          title: 'Sales',
                          trailing: data?.sales?.name ?? '-',
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        TextRowWidget(
                          title: 'Tugas',
                          trailing: data?.task,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        TextRowWidget(
                          title: 'Deskripsi',
                          trailing: data?.description,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        TextRowWidget(
                          title: 'Produk',
                          trailing: products,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        TextRowWidget(
                          title: 'Tipe',
                          trailing: data?.type,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        TextRowWidget(
                          title: 'Status',
                          trailing: data?.status,
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        TextRowWidget(
                          title: 'Tanggal Mulai',
                          trailing: DateFormat('dd/MM/yyyy').format(data!.expectedStartDate),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 24.h,
                  ),
                  state.data?.type == 'pembuat' || widget.isFromAssignment
                      ? const SizedBox()
                      : Row(
                          children: [
                            Checkbox.adaptive(
                              value: isSupervisorJoined,
                              onChanged: (val) {
                                setState(() {
                                  isSupervisorJoined = val!;
                                });
                              },
                              side: const BorderSide(color: kSoftGrey, width: 0.5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            const CustomTextWidget(text: 'Supervisor bergabung dalam kunjungan')
                          ],
                        )
                ]),
              );
            }
          default:
            GetVisitByIdInitial();
        }
        return Padding(
          padding: EdgeInsets.only(top: 24.h),
          child: const LoadingWidget(),
        );
      },
    );
  }
}
