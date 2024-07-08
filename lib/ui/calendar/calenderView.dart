import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../custom/appToolbar/AppToolbar.dart';

class CalenderView extends StatefulWidget {
  const CalenderView({super.key});

  @override
  State<CalenderView> createState() => _CalenderViewState();
}

class _CalenderViewState extends State<CalenderView> {

  DateTime today = DateTime.now();

  void _onDaySelected(DateTime day, DateTime focusedDay){
    setState(() {
      today = day;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.green.shade100,
        child: Column(
          children: [
            AppToolbarView(titleName: 'Forex'),
            Expanded(
              child: TableCalendar(
                locale: "en",
                rowHeight: 60,
                headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true,),
                availableGestures: AvailableGestures.all,
                selectedDayPredicate: (day) => isSameDay(day, today),
                focusedDay:  today,
                firstDay: DateTime.utc(2001,10,16),
                lastDay: DateTime.utc(2035,1,14),
                onDaySelected: _onDaySelected,
                calendarStyle: ,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
