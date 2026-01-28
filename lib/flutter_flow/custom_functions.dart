import 'dart:math' as math;

int? calculateYearsBetween(
  DateTime? startDate,
  DateTime? endDate,
) {
  if (startDate == null || endDate == null) return null;

  int yearDiff = endDate.year - startDate.year;

  // Adjust if the end month/day is before the start month/day
  if (endDate.month < startDate.month ||
      (endDate.month == startDate.month && endDate.day < startDate.day)) {
    yearDiff--;
  }

  return yearDiff;
}

int? calculateBalance(
  int? amount,
  int? balance,
) {
  // create a function that will minus the amount to the currentbalance
// Check for null values
  if (amount == null || balance == null) {
    return null; // Handle null values
  }

  // Return the new balance after subtraction
  return balance - amount; // Subtract amount from balance
}

int? getValueFromContractStatus(String? type) {
  if (type == 'Lot') {
    return 1500;
  } else if (type == 'nitche') {
    return 1000;
  } else {
    return 0; // Optional default if status is neither
  }
}

DateTime? add5yrs() {
  // add 5years in the current year
  return DateTime.now().add(Duration(days: 5 * 365)); // Adding 5 years
}

int? renewBalance(
  int? years,
  int? initialFee,
) {
  // Check for null values
  if (years == null || initialFee == null) {
    return null;
  }

  // Calculate and return the renewal balance
  return initialFee * years;
}

// Function to check if a contract is expired or about to expire (within 30 days)
bool isContractExpiring(DateTime? expirationDate) {
  if (expirationDate == null) return false;
  
  DateTime now = DateTime.now();
  DateTime thirtyDaysFromNow = now.add(Duration(days: 30));
  
  // Return true if contract is expired or expires within 30 days
  return expirationDate.isBefore(thirtyDaysFromNow);
}

int? newCustomFunction(
  int? years,
  int? initialfee,
) {
  if (years == null || initialfee == null) {
    return null; // Handle null values
  }
  int totalBalance = years * initialfee; // Calculate total balance
  return totalBalance; // Return as string
}

DateTime? newExpiration(int? years) {
  // add the given years in the current year and return the value
  if (years == null) {
    return null;
  }
  return DateTime.now().add(Duration(
      days: years * 365)); // Adding the given years to the current date
}

int? newCustomFunction2(int? number) {
  // Create a function that will multiply the given number by 100
  if (number == null) {
    return null; // Handle null values
  }
  return number * 100; // Multiply the given number by 100
}

int? newCustomFunction3(
  int? amount,
  int? balance,
) {
  // Check for null values
  if (amount == null || balance == null) {
    return null; // Handle null values
  }

  // Return the new balance after subtraction
  return balance - amount; // Subtract amount from balance
}

String? newCustomFunction4() {
  // create a function that will generate unique transctionid have a (year)-id
// Generate a unique transaction ID based on the current year and a random number
  int year = DateTime.now().year;
  int randomId = math.Random().nextInt(100000); // Generate a random number
  return '$year-$randomId'; // Format as "year-randomId"
}

int? calculateTotalContractValue(
  int? renewalFee,
  int? years,
) {
  // Calculate total contract value using formula: (renewal fee × years) - renewal fee
  if (renewalFee == null || years == null) {
    return null;
  }
  return (renewalFee * years) - renewalFee;
}

int? calculateRenewalFinalAmount(
  int? contractAmount,
  int? years,
  int? renewalFee,
) {
  // New renewal calculation: (contractAmount × years) - renewalFee
  if (contractAmount == null || years == null || renewalFee == null) {
    return null; // Handle null values
  }
  
  int totalContractValue = contractAmount * years;
  int finalAmount = totalContractValue - renewalFee;
  
  return finalAmount;
}

int? calculateYearsFromExpirationDate(DateTime? expirationDate) {
  // Calculate years from current date to expiration date
  if (expirationDate == null) return null;
  
  DateTime now = DateTime.now();
  int yearDiff = expirationDate.year - now.year;
  
  // Adjust if the expiration month/day is before the current month/day
  if (expirationDate.month < now.month ||
      (expirationDate.month == now.month && expirationDate.day < now.day)) {
    yearDiff--;
  }
  
  return yearDiff > 0 ? yearDiff : 1; // Minimum 1 year
}

String? generateTransactionCode() {
  // generate a function that will generate a unique transaction id. the format must be 'year-number'
  int year = DateTime.now().year;
  int randomId = math.Random().nextInt(100000); // Generate a random number
  return '$year-$randomId'; // Format as "year-randomId"
}
