import 'package:flutter/material.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/utils/extensions/toast_extension.dart';
import 'package:space_trade_test/core/widgets/core_widgets.dart';
import 'package:space_trade_test/features/auth/presentation/common/otp_verification_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/signup_information_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/widgets/go_to_login_text.dart';

class SelectCountryMobileScreen extends StatefulWidget {
  final PreSignupParams signupParams;
  const SelectCountryMobileScreen({super.key, required this.signupParams});

  @override
  State<SelectCountryMobileScreen> createState() =>
      _SelectCountryMobileScreenState();
}

class _SelectCountryMobileScreenState extends State<SelectCountryMobileScreen> {
  AvailableCountries? selectedCountry;
  String step = '1';
  onSelected(AvailableCountries country) {
    setState(() {
      selectedCountry = country;
      if (step == '1') {
        step = '2';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      body: Column(
        children: [
          SpaceTradeHeaderMobile(
            step: step,
            title: 'Select country',
            subtitle: 'To help us Personalize your experience. Kindly select 1',
          ),
          VerticalSpacing(22),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Wrap(
              spacing: 8,
              runSpacing: 13,
              children:
                  AvailableCountries.values.map((country) {
                    return _AvailableCountryWidget(
                      selectedCountry: selectedCountry,
                      country: country,
                      onSelected: onSelected,
                    );
                  }).toList(),
            ),
          ),
          VerticalSpacing(context.screenHeight * (320 / 812)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SpaceButton(
              title: 'Next',
              onTap: () {
                if (selectedCountry != null) {
                  context.push(
                    SignupInformationMobileScreen(
                      selectedCountry: selectedCountry!,
                      signupParams: widget.signupParams,
                    ),
                  );
                } else {
                  context.showCustomToast(
                    title: 'Action Required',
                    subtitle: 'Please select a country',
                    type: ToastType.warning,
                  );
                }
              },
            ),
          ),
          VerticalSpacing(24),
          GoToLoginText(),
          VerticalSpacing(24),
        ],
      ),
    );
  }
}

class _AvailableCountryWidget extends StatelessWidget {
  const _AvailableCountryWidget({
    required this.selectedCountry,
    required this.country,
    required this.onSelected,
  });

  final AvailableCountries? selectedCountry;
  final AvailableCountries country;
  final Function(AvailableCountries) onSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(country),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border.all(
            color:
                selectedCountry == country
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).dividerColor,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //
            Text(country.flag, style: TextStyle(fontSize: 24)),
            HorizontalSpacing(12),
            //
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '${country.name} ',
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 14),
                    ),
                    Text(
                      country.code,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: context.colorScheme.outline,
                      ),
                    ),
                  ],
                ),

                VerticalSpacing(4),
                Text(
                  country.currency,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum AvailableCountries {
  nigeria('Nigeria', '+234', 'Nigerian Naira {₦}', '🇳🇬'),
  southAfrica('South Africa', '+27', 'South African Rand {R}', '🇿🇦');

  const AvailableCountries(this.name, this.code, this.currency, this.flag);
  final String name;
  final String code;
  final String currency;
  final String flag;
}
