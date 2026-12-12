import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:invoice_viewer/consts/const_colors.dart';
import 'package:invoice_viewer/data/mock_data.dart';
import 'package:invoice_viewer/models/invoice_model.dart';
import 'package:invoice_viewer/screens/create_invoice_screen.dart';
import 'package:invoice_viewer/screens/invoice_detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<Invoice> _invoices = [];
  bool _isLoading = true;

  double _totalEarnings = 0;
  double _pendingAmount = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('invoices_data');

    if (data == null) {
      _invoices = getMockInvoices();
    } else {
      List decoded = jsonDecode(data);

      _invoices = decoded.map((e) {
        return Invoice(
          id: e['id'],
          customerName: e['customerName'],
          date: e['date'],
          isPaid: e['isPaid'],
          items: (e['items'] as List).map((i) {
            return InvoiceItem(
              description: i['description'],
              quantity: i['quantity'],
              price: i['price'],
            );
          }).toList(),
        );
      }).toList();
    }

    _calculateTotals();

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();

    List data = _invoices.map((invoice) {
      return {
        'id': invoice.id,
        'customerName': invoice.customerName,
        'date': invoice.date,
        'isPaid': invoice.isPaid,
        'items': invoice.items.map((item) {
          return {
            'description': item.description,
            'quantity': item.quantity,
            'price': item.price,
          };
        }).toList(),
      };
    }).toList();

    await prefs.setString('invoices_data', jsonEncode(data));
  }

  void _calculateTotals() {
    double earnings = 0;
    double pending = 0;

    for (var invoice in _invoices) {
      if (invoice.isPaid) {
        earnings += invoice.grandTotal;
      } else {
        pending += invoice.grandTotal;
      }
    }

    _totalEarnings = earnings;
    _pendingAmount = pending;
  }

  Future<void> _createInvoice() async {
    final newInvoice = await Navigator.push<Invoice>(
      context,
      MaterialPageRoute(builder: (context) => const CreateInvoiceScreen()),
    );

    if (newInvoice != null) {
      setState(() {
        _invoices.insert(0, newInvoice);
        _calculateTotals();
      });

      _saveData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        toolbarHeight: 50.h,
        backgroundColor: ConstColors.primaryColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          "Invoices",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createInvoice,
        backgroundColor: ConstColors.primaryColor,
        elevation: 3,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          "New Invoice",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
              children: [
                Text(
                  "Overview",
                  style: GoogleFonts.poppins(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                SizedBox(height: 5.h),

                Text(
                  "Here's what's happening with your invoices.",
                  style: TextStyle(fontSize: 10.sp, color: Colors.grey[600]),
                ),

                SizedBox(height: 15.h),

                Row(
                  children: [
                    _buildSummary(
                      Icons.account_balance_wallet_outlined,
                      "Total Earnings",
                      ConstColors.paidColor,
                      _totalEarnings.toInt(),
                    ),

                    SizedBox(width: 8.w),

                    _buildSummary(
                      Icons.pending_actions_outlined,
                      "Pending Amount",
                      ConstColors.pendingColor,
                      _pendingAmount.toInt(),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recent Invoices",
                      style: GoogleFonts.poppins(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: ConstColors.primaryColor.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Text(
                        "${_invoices.length} Invoices",
                        style: TextStyle(
                          color: ConstColors.primaryColor,
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10.h),

                if (_invoices.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20.sp),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 40.sp,
                          color: Colors.grey[400],
                        ),

                        SizedBox(height: 8.h),

                        Text(
                          "No Invoices Yet",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(height: 5.h),

                        Text(
                          "Create your first invoice to get started.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _invoices.length,
                  itemBuilder: (context, index) {
                    Invoice invoice = _invoices[index];

                    return _buildCard(invoice, index);
                  },
                ),
                SizedBox(height: 35.h),
              ],
            ),
    );
  }

  Widget _buildSummary(IconData icon, String title, Color color, int amount) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(15.sp),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(6.sp),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(icon, color: color, size: 21.sp),
            ),

            SizedBox(height: 10.h),

            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.sp,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(height: 5.h),

            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                "₹$amount",
                style: GoogleFonts.poppins(
                  fontSize: 19.sp,
                  fontWeight: FontWeight.bold,
                  color: ConstColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(Invoice invoice, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => InvoiceDetailScreen(
              invoice: invoice,
              onUpdate: () {
                setState(() {
                  invoice.isPaid = !invoice.isPaid;
                  _calculateTotals();
                });

                _saveData();
              },
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
        ),

        child: Padding(
          padding: EdgeInsets.all(12.sp),
          child: Row(
            children: [
              CircleAvatar(
                radius: 19.r,
                backgroundColor: invoice.isPaid
                    ? ConstColors.paidColor.withOpacity(0.1)
                    : ConstColors.unpaidColor.withOpacity(0.1),

                child: Text(
                  invoice.customerName.isNotEmpty
                      ? invoice.customerName[0].toUpperCase()
                      : "?",
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: invoice.isPaid
                        ? ConstColors.paidColor
                        : ConstColors.unpaidColor,
                  ),
                ),
              ),

              SizedBox(width: 10.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      invoice.customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 3.h),

                    Text(
                      invoice.id,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: Colors.grey[600],
                      ),
                    ),

                    SizedBox(height: 2.h),

                    Text(
                      invoice.date,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "₹${invoice.grandTotal.toInt()}",
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                      color: ConstColors.primaryColor,
                    ),
                  ),

                  SizedBox(height: 5.h),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 9.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: invoice.isPaid
                          ? ConstColors.paidColor.withOpacity(0.1)
                          : ConstColors.unpaidColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20.r),
                    ),

                    child: Text(
                      invoice.isPaid ? "PAID" : "UNPAID",
                      style: TextStyle(
                        color: invoice.isPaid
                            ? ConstColors.paidColor
                            : ConstColors.unpaidColor,
                        fontSize: 8.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(width: 5.w),

              Icon(Icons.chevron_right, color: Colors.grey[400], size: 16.sp),
            ],
          ),
        ),
      ),
    );
  }
}
