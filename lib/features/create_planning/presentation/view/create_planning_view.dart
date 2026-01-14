import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/custom_dialog_widget.dart';
import 'package:taskmen/app/widgets/custom_dropdown.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/app/widgets/primary_button.dart';
import 'package:taskmen/app/widgets/textfield_with_label.dart';
import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';
import 'package:taskmen/features/create_planning/presentation/bloc/get_sales_cubit/get_sales_cubit.dart';
import 'package:taskmen/features/planning/domain/usecase/create_planning_usecase.dart';
import 'package:taskmen/features/planning/presentation/bloc/create_planning_cubit/create_planning_cubit.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/helpers.dart';

class CreatePlanningView extends StatelessWidget {
  const CreatePlanningView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<GetSalesCubit>()..getSales(),
        ),
        BlocProvider(
          create: (context) => sl<CreatePlanningCubit>(),
        ),
      ],
      child: const CreatePlanningPage(),
    );
  }
}

class CreatePlanningPage extends StatefulWidget {
  const CreatePlanningPage({super.key});

  @override
  State<CreatePlanningPage> createState() => _CreatePlanningPageState();
}

class _CreatePlanningPageState extends State<CreatePlanningPage> {
  final TextEditingController _periodC = TextEditingController();
  final TextEditingController _titleC = TextEditingController();
  final _keyForm = GlobalKey<FormState>();
  SalesDatumEntity? _selectedSales;
  DateTimeRange _selectedDate = DateTimeRange(
      start: DateTime.now(), end: DateTime.now().add(const Duration(days: 6)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: 24.h, left: 24.w, right: 24.w),
        child: createPlanningConsumer(),
      ),
      appBar: customAppBar(
          automaticallyImplyLeading: false,
          title: 'Buat Planning',
          actionIcons: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            )
          ]),
      body: Form(
        key: _keyForm,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: ListView(
            children: [
              SizedBox(
                height: 24.h,
              ),
              salesBuilder(),
              SizedBox(
                height: 16.h,
              ),
              TextFieldWithLabel(
                controller: _titleC,
                validator: (val) => val!.isEmpty ? 'Tidak boleh kosong' : null,
                label: 'Judul Planning',
                hintText: 'Planning',
              ),
              SizedBox(
                height: 16.h,
              ),
              TextFieldWithLabel(
                validator: (val) => val!.isEmpty ? 'Tidak boleh kosong' : null,
                controller: _periodC,
                isReadOnly: true,
                suffixIcon: const Icon(Icons.calendar_today_outlined),
                label: 'Periode',
                hintText: 'Pilih periode',
                onTap: () async {
                  final pickedDate = await selectDateRange();
                  if (pickedDate != null && pickedDate != _selectedDate) {
                    setState(() {
                      _selectedDate = pickedDate;
                      _periodC.text =
                          '${DateFormat('dd/MM/yyyy').format(_selectedDate.start)} - ${DateFormat('dd/MM/yyyy').format(_selectedDate.end)}';
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget createPlanningConsumer() =>
      BlocConsumer<CreatePlanningCubit, CreatePlanningState>(
        listener: (context, state) {
          switch (state) {
            case CreatePlanningSuccess():
              {
                showDialog(
                    context: context,
                    builder: (_) => SuccessDialog(
                        message: state.message,
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        }));
              }
            case CreatePlanningFailed():
              {
                showDialog(
                    context: context,
                    builder: (_) => ErrorDialog(
                          message: state.error.message,
                        ));
              }
            default:
              CreatePlanningInitial();
          }
        },
        builder: (context, state) {
          return PrimaryButton(
              isLoading: state is CreatePlanningLoading,
              onPressed: () {
                if (_keyForm.currentState!.validate()) {
                  context.read<CreatePlanningCubit>().createPlanning(
                      params: PlanningParams(
                          name: _titleC.text,
                          assignToId: _selectedSales!.id,
                          datePeriod: _selectedDate));
                }
              },
              title: 'Save');
        },
      );

  BlocBuilder<GetSalesCubit, GetSalesState> salesBuilder() {
    return BlocBuilder<GetSalesCubit, GetSalesState>(
      builder: (context, state) {
        if (state is GetSalesSuccess) {
          return CustomDropdown(
            validator: (val) => val == null ? 'Tidak boleh kosong' : null,
            label: 'Sales',
            items: state.data
                .map((e) => DropdownMenuItem(
                    value: e,
                    child: CustomTextWidget(
                      text: e.name,
                      size: 16,
                    )))
                .toList(),
            onChanged: (val) {
              setState(() {
                _selectedSales = val;
              });
            },
            value: _selectedSales,
            hintText: 'Select sales',
          );
        }
        return const LoadingWidget();
      },
    );
  }
}
