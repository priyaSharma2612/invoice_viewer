import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:invoice_viewer/consts/const_colors.dart';
import 'package:invoice_viewer/models/invoice_model.dart';
import 'package:invoice_viewer/widgets/custom_textfield.dart';

class CreateInvoiceScreen extends StatefulWidget {
  const CreateInvoiceScreen({super.key});

  @override
  State<CreateInvoiceScreen> createState() => _CreateInvoiceScreenState();
}

class _CreateInvoiceScreenState extends State<CreateInvoiceScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _dateController = TextEditingController();

  final _descController = TextEditingController();
  final _qtyController = TextEditingController();
  final _priceController = TextEditingController();

  List<InvoiceItem> _newItems = [];

  @override
  void dispose() {
    _nameController.dispose();
    _dateController.dispose();
    _descController.dispose();
    _qtyController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  double get grandTotal => _newItems.fold(0, (sum, item) => sum + item.total);

  void _addItem() {
    String description = _descController.text.trim();
    int? quantity = int.tryParse(_qtyController.text);
    double? price = double.tryParse(_priceController.text);

    if (description.isEmpty ||
        quantity == null ||
        price == null ||
        quantity <= 0 ||
        price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter valid item details")),
      );
      return;
    }

    setState(() {
      _newItems.add(
        InvoiceItem(description: description, quantity: quantity, price: price),
      );

      _descController.clear();
      _qtyController.clear();
      _priceController.clear();
    });
  }

  void _removeItem(int index) {
    setState(() {
      _newItems.removeAt(index);
    });
  }

  void _saveInvoice() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_newItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please add at least one item")),
      );
      return;
    }

    final newInvoice = Invoice(
      id: "INV-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}",
      customerName: _nameController.text.trim(),
      date: _dateController.text.trim(),
      items: _newItems,
      isPaid: false,
    );

    Navigator.pop(context, newInvoice);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        toolbarHeight: 50.h,
        backgroundColor: ConstColors.primaryColor,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white, size: 20.sp),
        title: Text(
          "Create Invoice",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(14.sp),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "New Invoice",
                style: GoogleFonts.poppins(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: 2.h),

              Text(
                "Fill in the details below to create an invoice.",
                style: TextStyle(fontSize: 10.sp, color: Colors.grey[600]),
              ),

              SizedBox(height: 15.h),

              _buildSectionTitle("Customer Details", Icons.person_outline),

              SizedBox(height: 8.h),

              Container(
                padding: EdgeInsets.all(15.sp),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Column(
                  children: [
                    CustomTextField(
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      textController: _nameController,
                      icon: Icons.person_outline,
                      hint: 'Customer Name',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Customer name is required";
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 12.h),

                    CustomTextField(
                      autovalidateMode: AutovalidateMode.onUserInteraction,

                      textController: _dateController,
                      keyboardType: TextInputType.text,
                      icon: Icons.calendar_month_outlined,
                      hint: 'Invoice Date (e.g. 15 Dec 2026)',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Invoice date is required";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 18.h),

              _buildSectionTitle("Invoice Items", Icons.shopping_bag_outlined),

              SizedBox(height: 8.h),

              Container(
                padding: EdgeInsets.all(15.sp),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      textController: _descController,
                      icon: Icons.description_outlined,
                      hint: 'Item Description',
                    ),

                    SizedBox(height: 12.h),

                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            textController: _qtyController,
                            icon: Icons.numbers_outlined,
                            hint: 'Quantity',
                          ),
                        ),

                        SizedBox(width: 8.w),

                        Expanded(
                          child: CustomTextField(
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.done,
                            textController: _priceController,
                            icon: Icons.currency_rupee_sharp,
                            hint: 'Price (₹)',
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),

                    SizedBox(
                      width: double.infinity,
                      height: 38.h,
                      child: ElevatedButton.icon(
                        onPressed: _addItem,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ConstColors.primaryColor.withOpacity(
                            0.08,
                          ),
                          foregroundColor: ConstColors.primaryColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        icon: Icon(Icons.add, size: 16.sp),
                        label: const Text(
                          "Add Item",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 18.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Added Items",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    "${_newItems.length} Items",
                    style: TextStyle(fontSize: 10.sp, color: Colors.grey[600]),
                  ),
                ],
              ),

              SizedBox(height: 8.h),

              if (_newItems.isEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15.sp),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 30.sp,

                        color: Colors.grey[400],
                      ),

                      SizedBox(height: 8.h),

                      Text(
                        "No items added yet",
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 2.h),

                      Text(
                        "Add items using the form above.",
                        style: TextStyle(
                          fontSize: 9.sp,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),

              ..._newItems.asMap().entries.map((entry) {
                int index = entry.key;
                InvoiceItem item = entry.value;

                return Container(
                  margin: EdgeInsets.only(bottom: 6.h),
                  padding: EdgeInsets.all(12.sp),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(11.r),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 30.h,
                        width: 35.w,
                        decoration: BoxDecoration(
                          color: ConstColors.primaryColor.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(
                          Icons.inventory_2_outlined,
                          color: ConstColors.primaryColor,
                          size: 18.sp,
                        ),
                      ),

                      SizedBox(width: 10.w),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.description,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            SizedBox(height: 3.h),

                            Text(
                              "${item.quantity} × ₹${item.price}",
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "₹${item.total.toInt()}",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: ConstColors.primaryColor,
                            ),
                          ),

                          const SizedBox(height: 4),

                          GestureDetector(
                            onTap: () => _removeItem(index),
                            child: Text(
                              "Remove",
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: Colors.red,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),

              SizedBox(height: 8.h),

              if (_newItems.isNotEmpty)
                Container(
                  padding: EdgeInsets.all(14.sp),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Grand Total",
                        style: GoogleFonts.poppins(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      Text(
                        "₹${grandTotal.toInt()}",
                        style: GoogleFonts.poppins(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: ConstColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),

              SizedBox(height: 20.h),

              SizedBox(
                width: double.infinity,
                height: 38.h,
                child: ElevatedButton.icon(
                  onPressed: _saveInvoice,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstColors.primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.save_outlined),
                  label: Text(
                    "Save Invoice",
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: ConstColors.primaryColor, size: 16.sp),

        SizedBox(width: 4.h),

        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
