
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactBloc.dart';
import '../../custom/appToolbar/AppToolbar.dart';

class ContactCoopView extends StatelessWidget {
  const ContactCoopView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppToolbarView(titleName: 'Contact Chandragiri'),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16.0, // Assuming padding is a defined constant
                top: 16.0,
                right: 16.0,
                bottom: 65.0,
              ),
              child: Container(
                height: MediaQuery.of(context).size.height,
                child: BlocBuilder<GetCoopContactBloc, ApiResponseState>(
                  builder: (context, state) {
                    if (state.status == Status.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state.status == Status.completed) {
                      return const Center(
                        child: Text("Hello World"),
                      );
                    } else if (state.status == Status.error) {  // Corrected the condition
                      return const Center(
                        child: Text("Something Went Wrong"),
                      );
                    }

                    return Container(); // Fallback if no condition matches
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


/*Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: BlocBuilder<GetCoopContactBloc, ApiResponseState>(
            builder: (context, state) {
              switch (state.status) {
                case Status.loading:
                  //show loading screen
                  return const CircularProgressIndicator();

                case Status.completed:
                  print("coop detail: ${jsonEncode(state.data)}");
                  return const Text("Hurray! got data");

                case Status.error:
                  return Text("Oops! ${state.message}");
                default:
                  return Container();
              }
            },
          ),
        ),
      ),
    );
  }*/

/*@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Movie Mania')),
      backgroundColor: Colors.black54,
      body: RefreshIndicator(
        onRefresh: () => _bloc.fetchMovieList(),
        child: StreamBuilder<ApiResponse<List<Movie>>>(
          stream: _bloc.movieListStream,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              switch (snapshot.data.status) {
                case Status.LOADING:
                  return Loading(
                    loadingMessage: snapshot.data.message,
                  );
                  break;
                case Status.COMPLETED:
                  return MovieList(movieList: snapshot.data.data);
                  break;
                case Status.ERROR:
                  return Error(
                    errorMessage: snapshot.data.message,
                    onRetryPressed: () => _bloc.fetchMovieList(),
                  );
                  break;
              }
            }
            return Container();
          },
        ),
      ),
    );
  }*/
}
