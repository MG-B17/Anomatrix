import 'package:anomatrix/core/errors/exception/exception.dart';
import 'package:anomatrix/core/helper/dio_helper/api_end_ponit.dart';
import 'package:anomatrix/core/helper/dio_helper/dio_helper.dart';
import 'package:anomatrix/features/dashboard/data/model/dash_board_model.dart';
import 'package:anomatrix/features/dashboard/domain/entity/dashboard_entity.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/variable/variables.dart';

class GetDashboardRemoteData {

  Future<DashboardEntity> getDashboard()async{
    try{
      final result = await DioHelper.getData(url:ApiEndPoint.dashboard,headers: {
        "Authorization":"Bearer ${Variables.token}"
      } );
      return DashBoardModel.formJson(json: result?.data);
    }catch(e){
      if(e is DioException){
        throw DashboardException(message: e.response?.data);
      }else{
        throw ServerException();
    }
    }

  }
}