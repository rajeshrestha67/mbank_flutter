import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/EventResponseDetails.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/EventRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/EventBloc/eventBloc.dart';

import '../../../../configs/Dimens.dart';
import '../../../../configs/Palette.dart';
import 'eventItemView.dart';

class EventView extends StatelessWidget {
  const EventView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<EventRepository>(
          create: (context) => EventRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<EventBloc>(
            create: (context) => EventBloc(
              eventRepository: context.read<EventRepository>(),
            )..add(FetchAllEvents()),
          ),
        ],
        child: const EventViewPage(),
      ),
    );
  }
}

class EventViewPage extends StatefulWidget {
  const EventViewPage({super.key});

  @override
  State<EventViewPage> createState() => _EventViewPageState();
}

class _EventViewPageState extends State<EventViewPage> {
  @override
  Widget build(BuildContext context) {
    return loadEventView();
  }

  Widget loadEventView() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: 0.0, horizontal: halfPadding),
      child: Container(
        decoration: BoxDecoration(
          color: Palette.backgroundColorForEvents(),
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          border: Border.all(
            color: Palette.green,
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(halfPadding),
          child: BlocBuilder<EventBloc, GlobalApiResponseState>(
            builder: (context, state) {
              if (state.status == GlobalApiStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state.status == GlobalApiStatus.completed) {
                return eventsDetails(state.data);
              } else if (state.status == GlobalApiStatus.error) {
                return Text("Oops! ${state.message}");
              }
              return Container(); // Fallback if no condition matches
            },
          ),
        ),
      ),
    );
  }

  Widget eventsDetails(List<EventResponseDetails> eventResponseDetailsList){
    return SizedBox(
      height: 25,
      width: MediaQuery.of(context).size.width,
      child: Container(
        // decoration: shadowEffect(),
        child: CarouselSlider(
            options: CarouselOptions(
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 10),
              autoPlayAnimationDuration:
              const Duration(milliseconds: 2000),
              enlargeCenterPage: true,
              viewportFraction: 1,
              aspectRatio: 1.0,
            ),
            // carouselController: CarouselController(),
            items: eventResponseDetailsList
                .map((item) => EventItemView(details: item))
                .toList()),
      ),
    );
  }
}
