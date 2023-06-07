import 'package:floor/floor.dart';

import '../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';

@dao
abstract class CustomerDetailsDao {
  @Query('SELECT * FROM CustomerDetails')
  Future<List<CustomerDetails>> getAllCustomerDetails();

  // @insert
  // Future<void> insertCustomerDetails(CustomerDetails customerDetails);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertCustomerDetails(CustomerDetails customerDetails);

// @Insert(onConflict: OnConflictStrategy.replace)
// Future<void> insertCustomerDetailsList(List<CustomerDetails> customerDetails);
//
@Query("DELETE FROM CustomerDetails")
Future<void> deleteAllCustomerDetails();
}
