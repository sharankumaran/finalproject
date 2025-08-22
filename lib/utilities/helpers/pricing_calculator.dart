
class TPricingcalculator {
  static double gettaxrateforlocation(String location) {
    return location == 'US' ? 0.07 : 0.05;
  }

  //dummy helper function for shipping cost
  static double getshippingcost(String location) {
    return location == 'US' ? 10.0 : 20.0;
  }

  static double calculateTotalPrice(double productPrice, String location) {
    double taxrate = gettaxrateforlocation(location);
    double taxamount = productPrice * taxrate;
    double shippingcost = getshippingcost(location);
    double totalprice = productPrice + taxamount + shippingcost;
    return totalprice;
  }

  //calculate shipping costtttttttttt
  static String calculateShippingCost(double productPrice, String location) {
    double shippingcost = getshippingcost(location);
    return shippingcost.toStringAsFixed(2);
  }

  //calculate taxxxxxxxxxxxxxxxxxxxxxxxx
  static String calculateTax(double productPrice, String location) {
    double taxRate = gettaxrateforlocation(location);
    double taxamount = productPrice + taxRate;
    return taxamount.toStringAsFixed(2);
  }

  static double getTaxrateforlocation(String location) {
    //look up tax rate for given location from a taxrate from database or API
    //return the appropirate taxRtae
    return 0.10;
  }

  static double getshippingCost(String location) {
    return 5.00;
  }
  // sum all cart values amd return total amountttttt
}
