import 'dart:async';

import 'package:flutter/material.dart';

class SpaceScaffold extends StatelessWidget {
  const SpaceScaffold({
    required this.body,
    this.wrapWithScrollableParent = true,
    this.includeSafeArea = true,
    this.appBar,
    this.bottomNavigationBar,
    super.key,
    this.resizeToAvoidBottomInset = true,
    this.canRefresh = false,
    this.onRefresh = Future<void>.value,
    this.physics = const AlwaysScrollableScrollPhysics(),
    this.floatingActionButton,
    this.floatingActionButtonLocation,
  });

  final Widget body;
  final bool wrapWithScrollableParent;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final bool? resizeToAvoidBottomInset;
  final bool includeSafeArea;
  final bool canRefresh;
  final Future<void> Function() onRefresh;
  final ScrollPhysics physics;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  @override
  Widget build(BuildContext context) => Scaffold(
    resizeToAvoidBottomInset: resizeToAvoidBottomInset,
    key: key,
    appBar: appBar,
    body: includeSafeArea ? SafeArea(child: _body) : _body,
    bottomNavigationBar: bottomNavigationBar,
    floatingActionButton: floatingActionButton,
    floatingActionButtonLocation: floatingActionButtonLocation,
  );

  Widget get _body => switch (wrapWithScrollableParent) {
    true =>
      canRefresh
          ? RefreshIndicator(
            onRefresh: onRefresh,
            child: SingleChildScrollView(physics: physics, child: body),
          )
          : SingleChildScrollView(child: body),
    false => body,
  };
}
