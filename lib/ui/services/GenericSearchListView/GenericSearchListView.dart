import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/network/ErrorHandler.dart';
import 'package:mbank_app_flutter/support/utils/dialogs/DialogManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/widget_extensions/ScaffoldWrapper.dart';
import 'package:mbank_app_flutter/ui/custom/appToolbar/CurvedToolbar.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/GenericSearchListItem.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListBloc.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericSearchListEvent.dart';
import 'package:mbank_app_flutter/ui/services/GenericSearchListView/bloc/GenericState.dart';

class GenericSearchListView<T> extends StatefulWidget {
  final Function(T) onItemSelected;
  final String listType;
  final GlobalKey<ScaffoldState>? scaffoldKey;

  const GenericSearchListView({
    Key? key,
    required this.onItemSelected,
    required this.listType,
    this.scaffoldKey,
  }) : super(key: key);

  @override
  State<GenericSearchListView<T>> createState() => _GenericSearchListViewState<T>();
}

class _GenericSearchListViewState<T> extends State<GenericSearchListView<T>> {
  final TextEditingController searchTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
      key: widget.scaffoldKey,
      body: SafeArea(
        child: Stack(
          children: [
            CurvedToolBar(
              titleName: widget.listType,
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: halfPadding,
                  right: halfPadding,
                  top: curvedToolbarBottomMargin),
              child: Card(
                color: Colors.white,
                child: buildList(),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildList() {
    return BlocConsumer<GenericSearchListBloc<T>, GenericApiResponse>(
      listener: (context, state) {
        if (state.status == GenericApiStatus.loading) {
          const Center(child: CircularProgressIndicator());
        } else if (state.status == GenericApiStatus.error) {
          if (state.exception != null) {
            print('Error: ${state.exception}');
            // ErrorHandler.handleError(state.exception!);
            DialogManager.showErrorDialog(description: "Something went wrong, please contact administrator");
          }
        }
      },
      builder: (context, state) {
        if (state.status == GenericApiStatus.completed) {
          if (state is GenericListSuccessState<T>) {
            List<T> itemList = state.data ?? [];
            return loadItemList(itemList);
          }
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget loadItemList(List<T> itemList) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          searchWidget(),
          Expanded(
            child: itemListView(itemList),
          )
        ],
      ),
    );
  }

  Widget searchWidget() {
    return SizedBox(
      height: 40,
      child: TextField(
        controller: searchTextController,
        onChanged: (value) {
          context.read<GenericSearchListBloc<T>>().add(GenericListSearchEvent(searchText: value));
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          prefixIcon: const Icon(Icons.search),
          hintText: "Search here..",//${widget.listType}",
          hintStyle: const TextStyle(
            color: Colors.grey,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey, width: 0.6),
            borderRadius: BorderRadius.circular(8.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey, width: 0.6),
            borderRadius: BorderRadius.circular(8.0),
          ),
          contentPadding: const EdgeInsets.all(0.0),
        ),
      ),
    );
  }

  Widget itemListView(List<T> itemList) {
    return (itemList.isNotEmpty)
        ? ListView.builder(
      itemCount: itemList.length,
      itemBuilder: (context, index) {
        T item = itemList[index];
        return InkWell(
          child: GenericSearchListItem<T>(item: item),
          onTap: () {
            widget.onItemSelected(item);
            Navigator.pop(context);
          },
        );
      },
    )
        : const Center(child: Text('No data found'));
  }
}