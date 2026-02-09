Create an iOS app to display List of credit card transactions and
the transaction detail
Instructions
• Build an app that shows a list of transactions on home screen, and each transaction should be
clickable to show the details in a second screen.
• In your network func/class, instead of making an api call, fetch the list of transactions from
transaction-list.json inside the package assessment.zip
• Display the list of transactions and show the merchant name/description and amount for each
transaction.
• On clicking any transaction, the user should be shown the transaction details page (scroll to
Figure 1. Transaction detail on page 2)
• On transaction details page, the user should see a green checkmark and Credit transaction as
title for CREDIT transactions and a red checkmark with Debit transaction title for DEBIT
transactions
• Transaction details has a ToolTip component which will expand/collapse when the user taps
show more/show less as shown in transaction-detail.gif inside package assessment.zip
o Original ToolTip message: Transactions are processed Monday to Friday (excluding
holidays).
o Additional expanded message: Transactions made before 8:30 pm ET Monday to Friday
(excluding holidays) will show up in your account the same day.
• Clicking the Close button will close the presented details page and navigate the user back to the
Transaction list page.
• Please feel free to assume the margins and padding for the UI given in the images
Additional Instructions:
• Please treat this more like a typical work task than as a test, and feel free to provide any notes on
what you would do next if given more time.
• Think of scalability when you design your project.
• Bonus points if you can build the UI programmatically.
• Please add unit tests wherever you see fit
• We want to encourage you to make your own choices. Hence, feel free to make your own
decisions if something is not clear in the instructions. What is important is not the choices that
you make, but the reasons behind them.
• Once you are done, zip the entire project folder and send it on email. Do not upload the
assignment to any remote repository (i.e. GitHub, Bitbucket).
• Use the latest production version of Xcode on the App store
We prefer Swift 6 and thread safe concurrency patterns along with Swift UI, although not a hard requirement. You are open to use UIKit if you are more comforatble with it.