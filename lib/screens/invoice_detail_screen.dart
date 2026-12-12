import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:invoice_viewer/consts/const_colors.dart';
import 'package:invoice_viewer/models/invoice_model.dart';

class InvoiceDetailScreen extends StatelessWidget {
  final Invoice invoice;
  final VoidCallback onUpdate;

  const InvoiceDetailScreen({
    super.key,
    required this.invoice,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        toolbarHeight: 50.h,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87, size: 20.sp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Invoice Details",
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(15.sp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(18.sp),
              decoration: BoxDecoration(
                color: ConstColors.primaryColor,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "INVOICE",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12.sp,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: invoice.isPaid
                              ? Colors.green.withOpacity(0.2)
                              : Colors.orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          invoice.isPaid ? "PAID" : "UNPAID",
                          style: TextStyle(
                            color: invoice.isPaid
                                ? Colors.greenAccent
                                : Colors.orangeAccent,
                            fontSize: 9.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15.h),

                  Text(
                    "Billed To",
                    style: TextStyle(color: Colors.white70, fontSize: 11.sp),
                  ),

                  SizedBox(height: 3.h),

                  Text(
                    invoice.customerName,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 21.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 15.h),

                  const Divider(color: Colors.white24),

                  SizedBox(height: 8.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Invoice ID",
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 9.sp,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            invoice.id,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Invoice Date",
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 9.sp,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            invoice.date,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 18.h),

            Text(
              "Invoice Items",
              style: GoogleFonts.poppins(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 8.h),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14.sp),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "DESCRIPTION",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "AMOUNT",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  ...invoice.items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        children: [
                          Container(
                            width: 35.w,
                            height: 30.h,
                            decoration: BoxDecoration(
                              color: ConstColors.bgColor,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Center(
                              child: Text(
                                "${item.quantity}x",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11.sp,
                                ),
                              ),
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
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),

                                SizedBox(height: 2.h),

                                Text(
                                  "₹${item.price} × ${item.quantity}",
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Text(
                            "₹${item.total.toInt()}",
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const Divider(color: Colors.black12),

                  SizedBox(height: 8.h),

                  Row(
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
                        "₹${invoice.grandTotal.toInt()}",
                        style: GoogleFonts.poppins(
                          fontSize: 19.sp,
                          fontWeight: FontWeight.bold,
                          color: ConstColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 18.h),

            SizedBox(
              width: double.infinity,
              height: 38.h,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: invoice.isPaid
                      ? Colors.white
                      : ConstColors.primaryColor,
                  foregroundColor: invoice.isPaid
                      ? ConstColors.primaryColor
                      : Colors.white,
                  elevation: 0,
                  side: invoice.isPaid
                      ? const BorderSide(color: Colors.black12)
                      : BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                ),

                onPressed: () {
                  onUpdate();
                  Navigator.pop(context);
                },

                icon: Icon(
                  invoice.isPaid
                      ? Icons.unpublished_sharp
                      : Icons.check_circle_outline,
                ),

                label: Text(
                  invoice.isPaid ? "Mark as Unpaid" : "Mark as Paid",
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            SizedBox(height: 10.h),

            Center(
              child: Text(
                "Thank you for your business!",
                style: TextStyle(fontSize: 8.sp, color: Colors.grey[500]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
