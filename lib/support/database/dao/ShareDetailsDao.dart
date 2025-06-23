
import 'package:floor/floor.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareDetails.dart';

@dao
abstract class ShareDetailsDao{
  @Query('SELECT * FROM ShareDetails')
  Future<List<ShareDetails>> getAllShareDetails();

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertShareDetails(ShareDetails shareDetails);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertShareDetailsList(List<ShareDetails> shareDetailList);

  @Query('DELETE * FROM ShareDetails')
  Future<void> deleteAllShareDetails();
}