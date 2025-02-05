import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mbank_app_flutter/configs/Dimens.dart';
import 'package:mbank_app_flutter/configs/Palette.dart';

class ContactMbank extends StatefulWidget {
  const ContactMbank({super.key});

  @override
  State<ContactMbank> createState() => _ContactMbankState();
}

class _ContactMbankState extends State<ContactMbank> {
  final Completer<GoogleMapController> _controller = Completer();

  static const LatLng _center = LatLng(27.695985, 85.343628);

  void _onMapCreated(GoogleMapController controller) {
    _controller.complete(controller);
  }

  final expandableHeight = 200.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            header(),
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(60),
                      topRight: Radius.circular(60),
                    ),
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  height: MediaQuery.of(context).size.height,
                  child: contactDetails(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget contactDetails() {
    return Padding(
      padding: const EdgeInsets.only(
          top: doublePadding, left: padding, right: padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 8,),
          const ContactUsContainer(
            title: 'Phone:',
            body: '+977-9804201067',
            icon: Icons.phone,
          ),
          SizedBox(height: 8,),
          const ContactUsContainer(
            title: 'Email:',
            body: 'info@mbank.com.np',
            icon: Icons.mail,
          ),
          SizedBox(height: 8,),
          const ContactUsContainer(
            title: 'Address:',
            body: 'Kattyani chowk, Mid-Baneshwor, \nkathmandu, Nepal',
            icon: Icons.location_on_rounded,
          ),
          SizedBox(height: 8,),
          const ContactUsContainer(
            title: 'Facebook:',
            body: 'https://www.facebook.com/\nmbank.technologies',
            icon: Icons.facebook,
          ),
          SizedBox(height: 8,),
          const ContactUsContainer(
            title: 'Web:',
            body: 'www.mbank.com.np',
            icon: Icons.language,
          ),
          SizedBox(height: 8,),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Contact Us For Any Queries",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          SizedBox(height: 8,),
          Container(
            color: Colors.blue,
            // height: MediaQuery.of(context).size.height * 0.6,
            width: MediaQuery.of(context).size.width,
            child: const Text('For Map'),
          ),
        ],
      ),
    );
  }

  Widget header() {
    return SliverAppBar(
      backgroundColor: Theme.of(context).colorScheme.primary,
      onStretchTrigger: () async {},
      pinned: true,
      floating: true,
      forceElevated: true,
      expandedHeight: expandableHeight,
      stretch: true,
      centerTitle: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 60,
              child: Image.asset(
                'assets/images/img_mbank_logo.png',
                height: 60,
              ),
            ),
            const SizedBox(height: 8),

          ],
        ),
        title:  const Text(
          'mbank Technology Pvt. Ltd',
          style: TextStyle(
            fontSize: 16,
            color: Palette.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        collapseMode: CollapseMode.pin,
      ),
    );
  }
/*Widget header(){
    return SliverPersistentHeader(
      pinned: true,
      delegate: _SliverAppBarDelegate(
        minHeight: 60.0, // Height when collapsed
        maxHeight: expandableHeight, // Height when expanded
        child: Container(
          color: Theme.of(context).colorScheme.primary,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isCollapsed = constraints.maxHeight <= 80.0;
              return Stack(
                fit: StackFit.expand,
                children: [
                  AnimatedPositioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    duration: const Duration(milliseconds: 300),
                    child: Container(
                      color: Theme.of(context).colorScheme.primary,
                      child: isCollapsed
                          ? Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              maxRadius: 20,
                              backgroundColor: Colors.white,
                              child: Image.asset(
                                'assets/images/img_mbank_logo.png',
                                height: 40,
                              ),
                            ),
                            const SizedBox(width: 8.0),
                            const Text(
                              'mbank Technology Pvt. Ltd',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                          : Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.center,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          CircleAvatar(
                            maxRadius: 65,
                            backgroundColor: Colors.white,
                            child: Image.asset(
                              'assets/images/img_mbank_logo.png',
                              height: 50,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          const Text(
                            'mbank Technology Pvt. Ltd',
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }*/
}

/*class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}*/

class ContactUsContainer extends StatelessWidget {
  final String title;
  final String body;
  final IconData icon;

  const ContactUsContainer({
    super.key,
    required this.title,
    required this.body,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.symmetric(vertical: extraSmallMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Card(
            elevation: 3,
            child: SizedBox(
              height: 40,
              width: 40,
              child: Padding(
                padding: const EdgeInsets.all(extraSmallPadding),
                child: Icon(
                  icon,
                  size: 24,
                ),
              ),
            ),
          ),
          SizedBox(width: 8,),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 8,),
          Flexible(
            child: Text(
              body,
            ),
          ),
        ],
      ),
    );
  }
}
