import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../configs/Dimens.dart';
import '../custom/appToolbar/AppToolbar.dart';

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
            SliverPersistentHeader(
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
                                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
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
                                        const SizedBox(height: 10,),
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
            ),
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                child: Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(60),
                      topRight: Radius.circular(60),
                    ),
                    color: Colors.white,
                  ),
                  height: MediaQuery.of(context).size.height,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: extraDoublePadding, left: padding, right: padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ContactUsContainer(
                          title: 'Phone:',
                          body: '+977-9804201067',
                          icon: Icons.phone,
                        ),
                        const ContactUsContainer(
                          title: 'Email:',
                          body: 'info@mbank.com.np',
                          icon: Icons.mail,
                        ),
                        const ContactUsContainer(
                          title: 'Address:',
                          body:
                              'Kattyani chowk, Mid-Baneshwor, \nkathmandu, Nepal',
                          icon: Icons.location_on_rounded,
                        ),
                        const ContactUsContainer(
                          title: 'Facebook:',
                          body: 'https://www.facebook.com/\nmbank.technologies',
                          icon: Icons.facebook,
                        ),
                        const ContactUsContainer(
                          title: 'Web:',
                          body: 'www.mbank.com.np',
                          icon: Icons.language,
                        ),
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
                        Container(
                          color: Colors.blue,
                          height: MediaQuery.of(context).size.height * 0.6,
                          width: MediaQuery.of(context).size.width,
                          child: const Text('For Map'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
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
}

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
      margin: const EdgeInsets.symmetric(vertical: extraSmallMargin),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            elevation: 3,
            child: Icon(
              icon,
              size: 20,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: padding),
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: padding),
            child: Text(
              body,
            ),
          ),
        ],
      ),
    );
  }
}
