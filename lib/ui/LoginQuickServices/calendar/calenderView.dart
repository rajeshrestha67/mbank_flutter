import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/coopCalendarRespository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/ui/LoginQuickServices/calendar/calendar_bloc/calendar_bloc.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/AppToolbar.dart';

class CalendarView extends StatelessWidget {
  const CalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<CoopCalendarRepository>(
          create: (context) => CoopCalendarRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<CoopCalendarBloc>(
            create: (context) => CoopCalendarBloc(
              coopCalendarRepository: context.read<CoopCalendarRepository>(),
            )..add(CoopCalendarFetchEvent()),
          ),
        ],
        child: const CalendarViewPage(),
      ),
    );
  }
}

class CalendarViewPage extends StatefulWidget {
  const CalendarViewPage({super.key});

  @override
  State<CalendarViewPage> createState() => _CalendarViewPageState();
}

class _CalendarViewPageState extends State<CalendarViewPage> {
  PDFDocument? coopCalender;
  bool _showProgressIndicator = false;

  void initialisePdf() async{
    coopCalender = await PDFDocument.fromURL("${AppConstants.baseUrl}${ApiConstants.coopCalendarPdf}/${AppConstants.clientId}.pdf");
    setState(() {

    });
  }
  @override
  void initState(){
    super.initState();
    initialisePdf();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _showProgressIndicator = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppToolbarView(titleName: "Calender",),
      body: coopCalender != null
          ? PDFViewer(
        document: coopCalender!,
      )
          : _showProgressIndicator
          ? const Center(child: CircularProgressIndicator())
          : const SizedBox.shrink(),
    );
  }
}
