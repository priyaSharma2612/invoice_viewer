# Invoice Viewer – Invoice Viewer App

Invoice Viewer is a Flutter-based invoice management application developed as part of an individual Flutter Development assignment.

The application provides a simple and user-friendly interface to create, view, and manage fictional invoices. It displays itemized invoice details, calculates totals, and allows users to manage payment statuses.

## Features

- *Dashboard:* View total earnings, pending amounts, and recent invoices.
- *Create Invoice:* Add customer details and create new invoices.
- *Itemized Invoices:* Add multiple items with descriptions, quantities, and prices.
- *Automatic Calculations:* Calculate item totals and the overall invoice amount.
- *Invoice Details:* View complete invoice information.
- *Payment Status:* Mark invoices as Paid or Unpaid.
- *Local Data Storage:* Save invoice information locally using SharedPreferences.
- *Persistent Data:* Retain saved invoices after restarting the application.
- *User-Friendly Interface:* Clean and responsive UI for a better user experience.

## Technology Stack

Technology and Purpose 

1. Flutter - Cross-platform UI development 
2. Dart - Application programming language 
3. SharedPreferences - Local data persistence 
4. Material Design - UI components and styling 
5. Git & GitHub - source code management 

## Application Workflow

1. Open the application and view the dashboard.
2. Navigate to the Create Invoice screen.
3. Enter customer information.
4. Add invoice items with their quantities and prices.
5. Review the automatically calculated invoice total.
6. Save the invoice.
7. Open the invoice to view its complete details.
8. Update its payment status when required.



### Installation

1. Clone the repository:

git clone https://github.com/priyaSharma2612/invoice_viewer.git


2. Navigate to the project directory:

cd invoice_viewer

3. Install dependencies:

flutter pub get


4. Run the application:

flutter run


## Data Management

Invoice Viewer uses local storage through SharedPreferences to persist invoice information.

The application uses mock invoice data. No real company integration or backend service is used.


Developed using Flutter and Dart.