import 'package:flutter/material.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';

Future<void> showReusableModalBottomSheet<T>(
  BuildContext context, {
  required String headerText,

  /// A list of widgets to display in the modal bottom sheet.
  List<T>? items,

  /// The widget that will be used to build/generate the list items.
  ///
  /// This represent a single item in the list.
  /// If this is null, A [ListTile] containing a [Text] widget will be used to build the list items.
  Widget Function(int)? itemWidget,

  /// An optional function that will be called when the user taps on a list item.
  ///
  /// This will be ignored if [itemWidget] is not null.
  /// If [itemWidget] is null, this must be provided.
  void Function(String)? onSelectItem,

  /// If this is not null, except for the [headerText], all other parameters will be ignored.
  Widget? customChild,
  bool showHeader = true,
  bool showCloseButton = false,
  //Space between the the notch and the header text
  bool allowKeyboardUsage = true,
  double spaceAboveHeader = 23,
  double spaceBelowHeader = 24,
}) async {
  await showModalBottomSheet(
    context: context,
    backgroundColor: context.theme.scaffoldBackgroundColor,
    isScrollControlled: allowKeyboardUsage,
    constraints: BoxConstraints(maxWidth: context.screenWidth),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(40),
        topRight: Radius.circular(40),
      ),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          Widget content = Stack(
            children: [
              SizedBox(
                width: context.screenWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    VerticalSpacing(spaceAboveHeader),
                    showHeader
                        ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    headerText,
                                    style: context.textTheme.titleSmall
                                        ?.copyWith(
                                          color: context.colorScheme.outline,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            VerticalSpacing(spaceBelowHeader),
                          ],
                        )
                        : SizedBox(),
                    customChild ??
                        Flexible(
                          child: ListView(
                            shrinkWrap: true,
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            children: [
                              ...ListTile.divideTiles(
                                context: context,
                                color: const Color.fromARGB(255, 234, 234, 234),
                                tiles: List.generate(
                                  (items != null) ? items.length : 0,
                                  //If the itemWidget is null, use the default ListTile widget
                                  itemWidget ??
                                      (index) {
                                        // When the itemWidget is null, the items is assumed to be of type String,
                                        // Since the default ListTile widget only accepts a String as the title.
                                        //
                                        // This conditional check to guard against a type error.
                                        if (items != null &&
                                            items is List<String>) {
                                          return ListTile(
                                            title: Align(
                                              child: Text(
                                                items[index] as String,
                                                style: TextStyle(
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              if (onSelectItem != null) {
                                                onSelectItem(
                                                  items[index] as String,
                                                );
                                              }
                                              Navigator.pop(context);
                                            },
                                          );
                                        } else {
                                          throw Exception(
                                            'The items must be of type List<String> when itemWidget is null',
                                          );
                                        }
                                      },
                                ),
                              ),
                              VerticalSpacing(40),
                            ],
                          ),
                        ),
                  ],
                ),
              ),
              if (showCloseButton)
                Positioned(
                  top: 25,
                  right: 20,
                  child: GestureDetector(
                    onTap: () => context.pop(),
                    child: Icon(Icons.cancel_outlined),
                  ),
                ),
            ],
          );
          // Conditionally wrap the content based on allowKeyboardUsage
          if (allowKeyboardUsage) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: SingleChildScrollView(child: content),
            );
          }
          return content;
        },
      );
    },
  );
}
