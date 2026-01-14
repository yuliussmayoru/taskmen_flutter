import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/primary_button.dart';
import 'package:taskmen/app/widgets/textfield_with_label.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/assignments/presentation/bloc/get_assignment_by_id_cubit/get_assignment_by_id_cubit.dart';
import 'package:taskmen/features/assignments/presentation/bloc/update_assignment_cubit/update_assignment_cubit.dart';
import 'package:taskmen/features/bottom_navigation/presentation/view/bottom_nav_view.dart';
import 'package:taskmen/features/create_assignment/domain/entities/products_entity.dart';
import 'package:taskmen/features/create_assignment/presentation/bloc/get_customer_cubit/get_customer_cubit.dart';
import 'package:taskmen/features/create_assignment/presentation/bloc/get_products_cubit/get_products_cubit.dart';
import 'package:taskmen/features/home/presentation/bloc/get_product_focus_cubit/get_product_focus_cubit.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../app/themes/color.dart';
import '../../../../app/widgets/custom_dialog_widget.dart';
import '../../../../app/widgets/custom_dropdown.dart';
import '../../../../app/widgets/custom_text_widget.dart';
import '../../../../app/widgets/loading_widget.dart';
import '../../../../core/utils/global_definition.dart';
import '../../../../core/utils/helpers.dart';
import '../../../assignments/domain/entities/type_assignment_entity.dart';
import '../../../assignments/presentation/bloc/get_type_assignment_cubit/get_type_assignment_cubit.dart';
import '../../../create_assignment/domain/entities/customer_entity.dart';

class CheckOutVisitFormView extends StatelessWidget {
  final int id;
  final bool isEdit;
  const CheckOutVisitFormView({
    super.key,
    required this.id,
    this.isEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<UpdateAssignmentCubit>()),
        BlocProvider(
          create: (context) =>
              sl<GetAssignmentByIdCubit>()..getAssignmentById(id: id),
        ),
        if (isEdit) ...[
          BlocProvider(
            create: (context) =>
                sl<GetTypeAssignmentCubit>()..getTypeAssignment(),
          ),
          BlocProvider(
            create: (context) => sl<GetProductFocusCubit>()..getProductFocus(),
          ),
          BlocProvider(
            create: (context) => sl<GetCustomerCubit>()..getCustomer(),
          ),
        ] else
          BlocProvider(create: (context) => sl<GetTypeAssignmentCubit>()),
      ],
      child: CheckOutVisitFormPage(isEdit: isEdit),
    );
  }
}

class CheckOutVisitFormPage extends StatefulWidget {
  final bool isEdit;

  const CheckOutVisitFormPage({super.key, this.isEdit = false});

  @override
  State<CheckOutVisitFormPage> createState() => _CheckOutVisitFormPageState();
}

class _CheckOutVisitFormPageState extends State<CheckOutVisitFormPage> {
  final TextEditingController _descriptionC = TextEditingController();
  final TextEditingController _dateC = TextEditingController();
  final _salesC = TextEditingController();
  final _taskC = TextEditingController();
  final _customerC = TextEditingController();
  TypeAssignmentDatumEntity? _selectedType;
  CustomerDatumEntity? _selectedCustomer;
  DateTime? _selectedDate;
  String? _selectedStatus;
  List<ProductDatumEntity> _productData = [];
  int? _salesId;
  int? _assignmentId;

  static const List<DropdownMenuItem<String>> _statusItems = [
    DropdownMenuItem(value: "A0", child: Text("A0")),
    DropdownMenuItem(value: "A1", child: Text("A1")),
    DropdownMenuItem(value: "A2", child: Text("A2")),
    DropdownMenuItem(value: "A3", child: Text("A3")),
  ];

  @override
  void dispose() {
    _taskC.dispose();
    _descriptionC.dispose();
    _customerC.dispose();
    _dateC.dispose();
    _salesC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: widget.isEdit,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        showDialog(
          context: context,
          builder: (_) => ConfirmDialog(
            message: 'Yakin ingin keluar?',
            onTapConfirm: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const BottomNavView()),
                (route) => false,
              );
            },
            titleConfirmBtn: 'Ya',
          ),
        );
      },
      child: Scaffold(
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 24.h),
          child: updateAssignmentConsumer(),
        ),
        appBar: customAppBar(
          title: widget.isEdit ? 'Edit Planning' : 'Check Out Kunjungan',
          automaticallyImplyLeading: false,
          actionIcons: [
            IconButton(
              onPressed: () {
                if (widget.isEdit) return Navigator.pop(context);

                showDialog(
                  context: context,
                  builder: (_) => ConfirmDialog(
                    message: 'Yakin ingin keluar?',
                    onTapConfirm: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BottomNavView(),
                        ),
                        (route) => false,
                      );
                    },
                    titleConfirmBtn: 'Ya',
                  ),
                );
              },
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: assignmentConsumer(),
        ),
      ),
    );
  }

  Widget assignmentConsumer() =>
      BlocConsumer<GetAssignmentByIdCubit, GetAssignmentByIdState>(
        listener: (context, state) {
          if (state is GetAssignmentByIdSuccess) {
            final data = state.data;
            setState(() {
              _assignmentId = data.id;
              _customerC.text = data.customer!.name;
              _taskC.text = data.task;
              _salesC.text = data.sales?.name ?? '-';
              _descriptionC.text = data.description;
              _productData = data.products!;
              _selectedStatus = data.status;
              _selectedDate = data.expectedStartDate;
              _dateC.text = DateFormat(
                'dd/MM/yyyy',
              ).format(data.expectedStartDate);
              _selectedCustomer = data.customer;
              _salesId = data.sales?.id ?? 1;
            });
            context.read<GetTypeAssignmentCubit>().getTypeAssignment();
          }
        },
        builder: (context, state) {
          switch (state) {
            case GetAssignmentByIdSuccess():
              {
                return formWidget();
              }
            case GetAssignmentByIdFailed():
              {
                return Center(child: Text(state.error.message));
              }
            default:
              GetAssignmentByIdInitial();
          }
          return const LoadingWidget();
        },
      );

  Widget formWidget() {
    return ListView(
      children: [
        SizedBox(height: 24.h),
        if (widget.isEdit)
          customerBuilder()
        else
          TextFieldWithLabel(
            label: 'Pelanggan',
            isDisabled: widget.isEdit ? false : true,
            isReadOnly: widget.isEdit ? false : true,
            controller: _customerC,
          ),
        SizedBox(height: 16.h),
        TextFieldWithLabel(
          controller: _salesC,
          label: 'Sales',
          isDisabled: true,
          isReadOnly: true,
        ),
        SizedBox(height: 16.h),
        TextFieldWithLabel(
          controller: _taskC,
          label: 'Tugas',
          isDisabled: widget.isEdit ? false : true,
          isReadOnly: widget.isEdit ? false : true,
        ),
        SizedBox(height: 16.h),
        TextFieldWithLabel(
          controller: _descriptionC,
          validator: (val) =>
              val!.isEmpty ? 'Deskripsi tidak boleh kosong' : null,
          label: 'Deskripsi',
          hintText: 'Isi Deskripsi',
          maxLines: 3,
        ),
        SizedBox(height: 16.h),
        if (widget.isEdit) multiProductWidget() else productsWidget(),
        SizedBox(height: 16.h),
        typeAssignmentBuilder(),
        SizedBox(height: 16.h),
        CustomDropdown(
          validator: (val) => val == null ? 'Status tidak boleh kosong' : null,
          label: 'Status',
          items: _statusItems,
          value: _selectedStatus,
          onChanged: (val) {
            setState(() {
              _selectedStatus = val;
            });
          },
          hintText: 'Pilih status',
        ),
        SizedBox(height: 16.h),
        TextFieldWithLabel(
          validator: (val) =>
              val!.isEmpty ? 'Tanggal tidak boleh kosong' : null,
          controller: _dateC,
          isReadOnly: true,
          onTap: () async {
            final pickedDate = await selectDate();
            if (pickedDate != null && pickedDate != _selectedDate) {
              setState(() {
                _selectedDate = pickedDate;
                _dateC.text = DateFormat('dd/MM/yyyy').format(pickedDate);
              });
            }
          },
          label: 'Tanggal Kunjungan',
          hintText: 'Pilih Tanggal',
          prefixIcon: const Icon(Icons.calendar_today_outlined),
        ),
        SizedBox(height: 24.h),
      ],
    );
  }

  Widget customerBuilder() {
    return BlocBuilder<GetCustomerCubit, GetCustomerState>(
      builder: (context, state) {
        if (state is GetCustomerSuccess) {
          return CustomDropdown(
            validator: (val) =>
                val == null ? 'Pelanggan tidak boleh kosong' : null,
            label: 'Pelanggan',
            value: _selectedCustomer?.id,
            items: state.data
                .map(
                  (e) => DropdownMenuItem(
                    value: e.id,
                    child: CustomTextWidget(text: e.name, size: 16),
                  ),
                )
                .toList(),
            onChanged: (val) {
              setState(() {
                _selectedCustomer = state.data
                    .where((element) => element.id == val)
                    .firstOrNull;
                _salesC.text = _selectedCustomer?.sales?.name ?? '';
                _salesId = _selectedCustomer?.sales?.id;
              });
            },
            hintText: 'Pilih Pelanggan',
          );
        }
        return const LoadingWidget();
      },
    );
  }

  Widget typeAssignmentBuilder() {
    return BlocBuilder<GetTypeAssignmentCubit, GetTypeAssignmentState>(
      builder: (context, state) {
        if (state is GetTypeAssignmentSuccess) {
          return CustomDropdown(
            validator: (val) => val == null ? 'Tipe tidak boleh kosong' : null,
            label: 'Tipe',
            value: _selectedType,
            items: state.data
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: CustomTextWidget(text: e.type, size: 16),
                  ),
                )
                .toList(),
            onChanged: (val) {
              setState(() {
                _selectedType = val;
              });
            },
            hintText: 'Pilih Tipe',
          );
        }
        return const LoadingWidget();
      },
    );
  }

  Future<dynamic> chooseProduct() {
    return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: kWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (_) => productsBuilder(),
    );
  }

  Widget productsBuilder() {
    return BlocProvider(
      create: (context) => sl<GetProductsCubit>()..getProducts(),
      child: BlocBuilder<GetProductsCubit, GetProductsState>(
        builder: (context, state) {
          if (state is GetProductsSuccess) {
            return state.data.isEmpty
                ? const CustomTextWidget(text: 'TIDAK ADA DATA')
                : Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const CustomTextWidget(
                              text: 'Tambah Produk',
                              size: 16,
                              weight: FontWeight.w500,
                            ),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.close_rounded),
                            ),
                          ],
                        ),
                        const Divider(color: kSoftGrey, thickness: 0.3),
                        SizedBox(height: 16.h),
                        ...List.generate(
                          state.data.length,
                          (index) => Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: ListTile(
                              onTap: () {
                                Navigator.pop(context);
                                if (!_productData.contains(state.data[index])) {
                                  setState(() {
                                    _productData.add(state.data[index]);
                                  });
                                }
                              },
                              shape: kRoundedBorder,
                              tileColor: kWhite,
                              title: CustomTextWidget(
                                text: state.data[index].name,
                              ),
                              trailing: const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
          }
          return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 30.h),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [LoadingWidget()],
            ),
          );
        },
      ),
    );
  }

  Widget multiProductWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: kWhite, borderRadius: kBorderRadius),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const CustomTextWidget(text: 'Product '),
              GestureDetector(
                onTap: () {
                  chooseProduct();
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: const Divider(thickness: 0.1, color: kSoftGrey),
          ),
          productFocusBuilder(),
        ],
      ),
    );
  }

  Widget productFocusBuilder() {
    return BlocConsumer<GetProductFocusCubit, GetProductFocusState>(
      listener: (context, state) {
        if (state is GetProductFocusSuccess) {
          final data = state.data;
          if (data.isNotEmpty) {
            setState(() {
              for (var element in data) {
                _productData.add(element.product);
              }
            });
          }
        }
      },
      builder: (context, state) {
        return state is GetProductFocusLoading
            ? const LoadingWidget()
            : _productData.isEmpty
            ? const CustomTextWidget(text: 'TAMBAHKAN PRODUK')
            : Column(
                children: List.generate(_productData.length, (index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 8.h),
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kWhite,
                      borderRadius: kBorderRadius,
                      border: Border.all(width: 0.2, color: kSoftGrey),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomTextWidget(text: _productData[index].name),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _productData.removeAt(index);
                            });
                          },
                          child: const Icon(Icons.cancel_outlined),
                        ),
                      ],
                    ),
                  );
                }),
              );
      },
    );
  }

  Widget productsWidget() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: kWhite, borderRadius: kBorderRadius),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextWidget(text: 'Product'),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: const Divider(thickness: 0.1, color: kSoftGrey),
          ),
          ...List.generate(_productData.length, (index) {
            return Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 8.h),
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
              decoration: BoxDecoration(
                color: kLightGrey.withValues(alpha: 0.2),
                borderRadius: kBorderRadius,
              ),
              child: CustomTextWidget(text: _productData[index].name, size: 16),
            );
          }),
        ],
      ),
    );
  }

  Widget updateAssignmentConsumer() {
    return BlocConsumer<UpdateAssignmentCubit, UpdateAssignmentState>(
      listener: (context, state) {
        switch (state) {
          case UpdateAssignmentSuccess():
            {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (_) => SuccessDialog(
                  message: state.data.message,
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const BottomNavView()),
                      (route) => false,
                    );
                  },
                ),
              );
            }
          case UpdateAssignmentFailed():
            {
              showDialog(
                context: context,
                builder: (_) => ErrorDialog(message: state.error.message),
              );
            }
          default:
            UpdateAssignmentInitial();
        }
      },
      builder: (context, state) {
        return PrimaryButton(
          isLoading: state is UpdateAssignmentLoading,
          onPressed: () {
            if (_selectedType == null) {
              showDialog(
                context: context,
                builder: (_) =>
                    const ErrorDialog(message: 'Tipe tidak boleh kosong'),
              );
            } else {
              context.read<UpdateAssignmentCubit>().updateAssignment(
                params: AssignmentParams(
                  id: _assignmentId,
                  salesId: _salesId!,
                  customerId: _selectedCustomer!.id,
                  taskName: _taskC.text,
                  description: _descriptionC.text,
                  status: _selectedStatus!,
                  type: _selectedType!.type,
                  expectedStartDate: _selectedDate!,
                  productId: _productData.map((e) => e.id).toList(),
                  form: widget.isEdit ? 'update-only' : 'update-assignment',
                ),
              );
            }
          },
          title: 'Simpan',
        );
      },
    );
  }
}
