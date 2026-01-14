import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/custom_dropdown.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/app/widgets/primary_button.dart';
import 'package:taskmen/app/widgets/textfield_with_label.dart';
import 'package:taskmen/core/utils/global_definition.dart';
import 'package:taskmen/features/assignments/domain/entities/type_assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/assignments/presentation/bloc/create_assignment_cubit/create_assignment_cubit.dart';
import 'package:taskmen/features/assignments/presentation/bloc/get_type_assignment_cubit/get_type_assignment_cubit.dart';
import 'package:taskmen/features/create_assignment/domain/entities/customer_entity.dart';
import 'package:taskmen/features/create_assignment/domain/entities/products_entity.dart';
import 'package:taskmen/features/create_assignment/presentation/bloc/get_customer_cubit/get_customer_cubit.dart';
import 'package:taskmen/features/create_assignment/presentation/bloc/get_products_cubit/get_products_cubit.dart';
import 'package:taskmen/features/home/presentation/bloc/get_product_focus_cubit/get_product_focus_cubit.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../app/widgets/custom_dialog_widget.dart';
import '../../../../core/utils/helpers.dart';

class CreateAssignmentView extends StatelessWidget {
  final int? planningId;
  const CreateAssignmentView({super.key, this.planningId});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<GetCustomerCubit>()..getCustomer(),
        ),
        BlocProvider(
          create: (context) =>
              sl<GetTypeAssignmentCubit>()..getTypeAssignment(),
        ),
        BlocProvider(
          create: (context) => sl<GetProductFocusCubit>()..getProductFocus(),
        ),
        BlocProvider(
          create: (context) => sl<CreateAssignmentCubit>(),
        ),
      ],
      child: CreateAssignmentPage(
        planningId: planningId,
      ),
    );
  }
}

class CreateAssignmentPage extends StatefulWidget {
  final int? planningId;
  const CreateAssignmentPage({super.key, this.planningId});

  @override
  State<CreateAssignmentPage> createState() => _CreateAssignmentPageState();
}

class _CreateAssignmentPageState extends State<CreateAssignmentPage> {
  final _keyForm = GlobalKey<FormState>();
  final _dateC = TextEditingController();
  final _salesC = TextEditingController();
  final _taskC = TextEditingController();
  final _descriptionC = TextEditingController();
  DateTime? _selectedDate;
  TypeAssignmentDatumEntity? _selectedType;
  String? _selectedStatus;
  CustomerDatumEntity? _selectedCustomer;
  final List<ProductDatumEntity?> _selectedProducts = [];
  int? _salesId;

  static const List<DropdownMenuItem<String>> _statusItems = [
    DropdownMenuItem(value: "A0", child: Text("A0")),
    DropdownMenuItem(value: "A1", child: Text("A1")),
    DropdownMenuItem(value: "A2", child: Text("A2")),
    DropdownMenuItem(value: "A3", child: Text("A3")),
  ];

  @override
  void dispose() {
    _salesC.dispose();
    _dateC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 24.h),
        child: createAssignmentConsumer(),
      ),
      appBar: customAppBar(
        title: 'Buat Penugasan',
        automaticallyImplyLeading: false,
        actionIcons: [
          IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close))
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Form(
          key: _keyForm,
          child: ListView(
            children: [
              SizedBox(
                height: 24.h,
              ),
              customerBuilder(),
              SizedBox(
                height: 16.h,
              ),
              TextFieldWithLabel(
                validator: (val) =>
                    val!.isEmpty ? 'Sales tidak boleh kosong' : null,
                controller: _salesC,
                label: 'Sales',
                isReadOnly: true,
                hintText: 'Pilih pelanggan terlebih dahulu',
              ),
              SizedBox(
                height: 16.h,
              ),
              TextFieldWithLabel(
                controller: _taskC,
                validator: (val) =>
                    val!.isEmpty ? 'Task Tidak boleh kosong' : null,
                label: 'Tugas',
                hintText: 'Isi Tugas',
              ),
              SizedBox(
                height: 16.h,
              ),
              TextFieldWithLabel(
                controller: _descriptionC,
                validator: (val) =>
                    val!.isEmpty ? 'Deskripsi tidak boleh kosong' : null,
                label: 'Deskripsi',
                hintText: 'Isi Deskripsi',
                maxLines: 3,
              ),
              SizedBox(
                height: 16.h,
              ),
              multiProductWidget(),
              SizedBox(
                height: 16.h,
              ),
              typeAssignmentBuilder(),
              SizedBox(
                height: 16.h,
              ),
              CustomDropdown(
                validator: (val) =>
                    val == null ? 'Status tidak boleh kosong' : null,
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
              SizedBox(
                height: 16.h,
              ),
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
                prefixIcon: const Icon(
                  Icons.calendar_today_outlined,
                ),
              ),
              SizedBox(
                height: 24.h,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget createAssignmentConsumer() {
    return BlocConsumer<CreateAssignmentCubit, CreateAssignmentState>(
      listener: (context, state) {
        switch (state) {
          case CreateAssignmentSuccess():
            {
              showDialog(
                  context: context,
                  builder: (_) => SuccessDialog(
                      message: state.data.message,
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }));
            }
          case CreateAssignmentFailed():
            {
              showDialog(
                  context: context,
                  builder: (_) => ErrorDialog(
                        message: state.error.message,
                      ));
            }
          default:
            CreateAssignmentInitial();
        }
      },
      builder: (context, state) {
        return PrimaryButton(
            isLoading: state is CreateAssignmentLoading,
            onPressed: () {
              final selectedProductId =
                  _selectedProducts.map((e) => e?.id).toList();
              final productsSet = selectedProductId.toSet().toList();
              Logger().i(productsSet);
              if (_keyForm.currentState!.validate()) {
                if (productsSet.isEmpty) {
                  showDialog(
                      context: context,
                      builder: (_) =>
                          const ErrorDialog(message: 'Produk harus diisi'));
                } else {
                  context.read<CreateAssignmentCubit>().createAssignment(
                      params: AssignmentParams(
                          salesId: _salesId!,
                          customerId: _selectedCustomer!.id,
                          taskName: _taskC.text,
                          description: _descriptionC.text,
                          status: _selectedStatus!,
                          type: _selectedType!.id,
                          expectedStartDate: _selectedDate!,
                          productId: productsSet));
                }
              }
            },
            title: 'Simpan');
      },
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
                  child: const Icon(Icons.add))
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            child: const Divider(
              thickness: 0.1,
              color: kSoftGrey,
            ),
          ),
          productFocusBuilder()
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
                _selectedProducts.add(element.product);
              }
            });
          }
        }
      },
      builder: (context, state) {
        return state is GetProductFocusLoading
            ? const LoadingWidget()
            : _selectedProducts.isEmpty
                ? const CustomTextWidget(text: 'TAMBAHKAN PRODUK')
                : Column(
                    children: List.generate(
                    _selectedProducts.length,
                    (index) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 8.h),
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: kWhite,
                          borderRadius: kBorderRadius,
                          border: Border.all(
                            width: 0.2,
                            color: kSoftGrey,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomTextWidget(
                                text: _selectedProducts[index]!.name),
                            GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedProducts.removeAt(index);
                                  });
                                },
                                child: const Icon(Icons.cancel_outlined))
                          ],
                        ),
                      );
                    },
                  ));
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
                .map((e) => DropdownMenuItem(
                    value: e,
                    child: CustomTextWidget(
                      text: e.type,
                      size: 16,
                    )))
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

  Widget customerBuilder() {
    return BlocBuilder<GetCustomerCubit, GetCustomerState>(
      builder: (context, state) {
        if (state is GetCustomerSuccess) {
          return CustomDropdown(
            validator: (val) =>
                val == null ? 'Pelanggan tidak boleh kosong' : null,
            label: 'Pelanggan',
            value: _selectedCustomer,
            items: state.data
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: CustomTextWidget(
                      text: e.name,
                      size: 16,
                    ),
                  ),
                )
                .toList(),
            onChanged: (val) {
              setState(() {
                _selectedCustomer = val;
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

  Future<dynamic> chooseProduct() {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: kWhite,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20), topRight: Radius.circular(20))),
        context: context,
        builder: (_) => productsBuilder());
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
                                icon: const Icon(Icons.close_rounded))
                          ],
                        ),
                        const Divider(
                          color: kSoftGrey,
                          thickness: 0.3,
                        ),
                        SizedBox(
                          height: 16.h,
                        ),
                        ...List.generate(
                            state.data.length,
                            (index) => Padding(
                                  padding: EdgeInsets.only(bottom: 8.h),
                                  child: ListTile(
                                    onTap: () {
                                      Navigator.pop(context);
                                      if (!_selectedProducts
                                          .contains(state.data[index])) {
                                        setState(() {
                                          _selectedProducts
                                              .add(state.data[index]);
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
                                ))
                      ],
                    ),
                  );
          }
          return Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 30.h),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LoadingWidget(),
                ],
              ));
        },
      ),
    );
  }
}
