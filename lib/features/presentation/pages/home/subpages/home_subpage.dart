import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:my_travaly/features/presentation/bloc/auth_cubit/auth_cubit.dart';
import 'package:my_travaly/features/presentation/bloc/auth_cubit/auth_state.dart';
import 'package:my_travaly/features/presentation/bloc/get_hotels_list_bloc/hotels_bloc.dart';
import 'package:my_travaly/features/presentation/pages/home/widgets/hotels_list_item_widget.dart';
import 'package:my_travaly/features/presentation/pages/home/widgets/search_widget.dart';
import 'package:my_travaly/features/presentation/pages/signin/signin_page.dart';
import 'package:my_travaly/features/presentation/view_model/hotel_view_model.dart';

class HomeSubPage extends StatefulWidget {
  const HomeSubPage({super.key});

  @override
  State<StatefulWidget> createState() => _HomeSubPageState();
}

class _HomeSubPageState extends State<HomeSubPage> {
  int pageKey = 1;
  final PagingController<int, HotelViewModel> _pagingController = PagingController(firstPageKey: 1);

  @override
  void initState() {
    BlocProvider.of<AuthCubit>(context).getAuthUser();
    _pagingController.addPageRequestListener((pageKey) {
      this.pageKey = pageKey;
      debugPrint("Hotels : PAGE - $pageKey , Size : ${_pagingController.itemList?.length}");
      BlocProvider.of<GetHotelsListBloc>(context).add(GetHotelsListEvent(page: pageKey));
    });
    super.initState();
  }

  void _performSearch(String query) {
    if (query.isNotEmpty) {
      BlocProvider.of<GetHotelsListBloc>(context).add(SearchHotelsEvent(searchedText: query));
    } else {
      FocusScope.of(context).unfocus();
      BlocProvider.of<GetHotelsListBloc>(context).add(GetHotelsListEvent(page: pageKey));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder(
          bloc: BlocProvider.of<AuthCubit>(context),
            builder: (context,state){
            if(state is AuthLoggedOut)
              {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) {
                      return const SignInPage();
                    },
                  ),
                );
              });
              }
          if(state is AuthSuccess)
            {
              return Text.rich(
                textAlign: TextAlign.end,
                TextSpan(
                  text: "Welcome ${state.user?.name.split(" ").first},",
                  children: <TextSpan>[
                    TextSpan(
                      text: ' lets find an epic stay!',
                      style: const TextStyle(
                        fontWeight: FontWeight.normal,
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            }
          return Text("Welcome");
        }),
        bottom: PreferredSize(preferredSize: Size.fromHeight(50.h), child: SearchWidget(onSearch: _performSearch)) ,
        actions: [PopupMenuButton<String>(
      onSelected: (String result) {
    if (result == 'logout') {
      BlocProvider.of<AuthCubit>(context).logout();
    }
    },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        const PopupMenuItem<String>(
          value: 'logout',
          child: Text('Logout'),
        ),]),
        ],

        automaticallyImplyLeading: false,
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .surface,
      ),
      body: BlocBuilder(
        bloc: BlocProvider.of<GetHotelsListBloc>(context),
        builder: (context, state) {
          if (state is HotelsListRetrievedSuccessfullyStatus) {
            if (/*_pagingController.itemList == null &&*/ (state.hotels.isEmpty)) {
              return Center(
                child: Text(
                  "No hotel(s) found",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
                ),
              );
            }

            /// initializing _pagingController.value
            if (_pagingController.itemList == null) {
              _pagingController.value = PagingState(
                nextPageKey: pageKey + 1,
                error: Text(
                  "Some error occurred",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
                ),
                itemList: state.hotels,
              );
            }
            else {
              _pagingController.itemList=state.hotels;
              // /// restricting further api call for next page
              // if ((state.hotels).length < 20) {
              //   _pagingController.appendLastPage(state.hotels);
              // }
              // else {
              //   _pagingController.appendPage(state.hotels, pageKey + 1);
              // }
            }
          }
          return CustomScrollView(
            slivers: <Widget>[
              PagedSliverList(
                pagingController: _pagingController,
                builderDelegate: PagedChildBuilderDelegate<HotelViewModel>(
                itemBuilder: (context, item, index) => HotelsListItemWidget(item),
              ))
            ],
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}
