import 'package:flutter/material.dart';
import 'package:space_trade_test/core/constants/size.dart';
import 'package:space_trade_test/core/theme/app_colors.dart';
import 'package:space_trade_test/core/utils/extensions/app_extensions.dart';
import 'package:space_trade_test/core/widgets/core_widgets.dart';
import 'package:space_trade_test/core/widgets/modal_bottom_sheet.dart';
import 'package:space_trade_test/features/auth/presentation/common/create_password_screen.dart';
import 'package:space_trade_test/features/auth/presentation/common/otp_verification_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/registration/views/select_country_mobile_screen.dart';
import 'package:space_trade_test/features/auth/presentation/widgets/go_to_login_text.dart';

class SignupInformationMobileScreen extends StatefulWidget {
  final AvailableCountries selectedCountry;
  final PreSignupParams signupParams;
  const SignupInformationMobileScreen({
    super.key,
    required this.selectedCountry,
    required this.signupParams,
  });

  @override
  State<SignupInformationMobileScreen> createState() =>
      _SignupInformationMobileScreenState();
}

class _SignupInformationMobileScreenState
    extends State<SignupInformationMobileScreen> {
  late TextEditingController emailController;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController howDidYouHearAboutUsController =
      TextEditingController();
  TextEditingController referralCodeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? selectedHowDidYouHear;
  bool isUsernameAvailable = false;
  bool showReferralField = false;

  final List<String> howDidYouHearOptions = [
    'Instagram',
    'Twitter',
    'Facebook',
    'SpaceTrade website',
    'Samuel banks',
    'Ponkiyor',
  ];

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController(text: widget.signupParams.email);
  }

  void _checkUsernameAvailability(String value) {
    // Simulate username availability check
    setState(() {
      isUsernameAvailable = value.toLowerCase() != 'spacetrade';
    });
  }

  void _showHowDidYouHearBottomSheet() {
    showReusableModalBottomSheet<String>(
      context,
      headerText: 'How did you hear about us?',
      showCloseButton: true,
      customChild: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...howDidYouHearOptions.map((option) {
              return InkWell(
                onTap: () {
                  setState(() {
                    selectedHowDidYouHear = option;
                    howDidYouHearAboutUsController.text = option;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.only(bottom: 13),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border(
                      bottom: BorderSide(
                        color: context.colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          option,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onSurface,
                          ),
                        ),
                      ),
                      HorizontalSpacing(10),
                      Radio<String>(
                        value: option,
                        groupValue: selectedHowDidYouHear,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                        onChanged: (value) {
                          setState(() {
                            selectedHowDidYouHear = value;
                            howDidYouHearAboutUsController.text = value ?? '';
                          });
                          Navigator.pop(context);
                        },
                        activeColor: Theme.of(context).primaryColor,
                      ),
                    ],
                  ),
                ),
              );
            }),
            VerticalSpacing(40),
          ],
        ),
      ),
    );
  }

  void _onGetStarted() {
    if (_formKey.currentState!.validate()) {
      context.push(
        CreatePasswordScreen(
          destination: CreatePasswordDestination.createAccount,
          preSignupParams: widget.signupParams,
          fullSignUpParams: FullSignUpParams(
            firstName: firstNameController.text,
            lastName: lastNameController.text,
            username: usernameController.text,
            phoneNumber: phoneNumberController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            SpaceTradeHeaderMobile(
              step: '3',
              title: 'Personal information',
              subtitle: 'Just a few more details to get started',
            ),
            VerticalSpacing(22),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Email', style: context.textTheme.labelMedium),
                  ),
                  VerticalSpacing(8),
                  SpaceTextField(
                    controller: emailController,
                    hintText: 'spacetrade@mail.com',
                    errorTextOnValidation: 'Please enter a valid email address',
                    readOnly: true,
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: context.colorScheme.outline,
                    ),
                  ),
                  VerticalSpacing(20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'First name',
                              style: context.textTheme.labelMedium,
                            ),
                            VerticalSpacing(8),
                            SpaceTextField(
                              controller: firstNameController,
                              errorTextOnValidation:
                                  'Please enter your first name',
                              hintText: 'E.g John',
                              prefixIcon: Icon(
                                Icons.person,
                                color: context.colorScheme.outline,
                              ),
                              textInputAction: TextInputAction.next,
                            ),
                          ],
                        ),
                      ),
                      HorizontalSpacing(10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Last name',
                              style: context.textTheme.labelMedium,
                            ),
                            VerticalSpacing(8),
                            SpaceTextField(
                              controller: lastNameController,
                              errorTextOnValidation:
                                  'Please enter your last name',
                              hintText: 'E.g Doe',
                              prefixIcon: Icon(
                                Icons.person,
                                color: context.colorScheme.outline,
                              ),
                              textInputAction: TextInputAction.next,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  VerticalSpacing(20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Username',
                      style: context.textTheme.labelMedium,
                    ),
                  ),
                  VerticalSpacing(8),
                  SpaceTextField(
                    controller: usernameController,
                    errorTextOnValidation: 'Please enter your username',
                    hintText: 'Create a Unique username',
                    onChanged: _checkUsernameAvailability,
                    prefixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '@',
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.colorScheme.outline,
                          ),
                        ),
                        HorizontalSpacing(10),
                        Container(
                          width: 1,
                          height: 18,
                          color: context.colorScheme.outline,
                        ),
                      ],
                    ),
                    suffixIcon:
                        usernameController.text.isNotEmpty
                            ? Icon(
                              isUsernameAvailable
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color:
                                  isUsernameAvailable
                                      ? Colors.green
                                      : Colors.red,
                            )
                            : null,
                    textInputAction: TextInputAction.next,
                  ),
                  VerticalSpacing(20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Phone number',
                      style: context.textTheme.labelMedium,
                    ),
                  ),
                  VerticalSpacing(8),
                  SpaceTextField(
                    controller: phoneNumberController,
                    errorTextOnValidation: 'Please enter your phone number',
                    hintText: '123456789',
                    maxLength: 10,
                    textInputType: TextInputType.phone,
                    prefixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.selectedCountry.flag,
                          style: TextStyle(fontSize: 20),
                        ),
                        HorizontalSpacing(5),
                        Text(
                          widget.selectedCountry.code,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.outline,
                          ),
                        ),
                        HorizontalSpacing(10),
                        Container(
                          width: 1,
                          height: 18,
                          color: context.colorScheme.outline,
                        ),
                      ],
                    ),
                    textInputAction: TextInputAction.next,
                  ),
                  VerticalSpacing(20),

                  // How did you hear about us Field
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      children: [
                        Text(
                          'How did you hear about us?',
                          style: context.textTheme.labelMedium,
                        ),
                        HorizontalSpacing(4),
                        Text(
                          '(Optional)',
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  VerticalSpacing(8),
                  SpaceTextField(
                    controller: howDidYouHearAboutUsController,
                    hintText: 'Samuel banks',
                    readOnly: true,
                    onTap: _showHowDidYouHearBottomSheet,
                    validate: false,
                    prefixIcon: Icon(
                      Icons.campaign_outlined,
                      color: context.colorScheme.outline,
                    ),
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down,
                      color: context.colorScheme.outline,
                    ),
                    textInputAction: TextInputAction.next,
                  ),
                  VerticalSpacing(20),

                  // Referral Code Field
                  Row(
                    children: [
                      Text(
                        'Referral code',
                        style: context.textTheme.labelMedium,
                      ),
                      HorizontalSpacing(4),
                      Text(
                        '{Optional}',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                  VerticalSpacing(8),
                  SpaceTextField(
                    controller: referralCodeController,
                    hintText: 'bossman1',
                    validate: false,
                    prefixIcon: Icon(
                      Icons.card_giftcard_outlined,
                      color: context.colorScheme.outline,
                    ),
                    suffixIcon: InkWell(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: context.theme.cardColor,
                          border: Border.all(color: AppColors.grey100),
                          borderRadius: BorderRadius.circular(4),
                        ),

                        child: Text(
                          'Apply code',
                          style: context.textTheme.labelMedium?.copyWith(
                            color: context.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                    textInputAction: TextInputAction.done,
                  ),
                  VerticalSpacing(30),
                  SpaceButton(title: 'Get Started', onTap: _onGetStarted),
                  VerticalSpacing(24),
                  GoToLoginText(),
                  VerticalSpacing(24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    usernameController.dispose();
    phoneNumberController.dispose();
    howDidYouHearAboutUsController.dispose();
    referralCodeController.dispose();
    super.dispose();
  }
}

class FullSignUpParams {
  final String firstName;
  final String lastName;
  final String username;
  final String phoneNumber;

  FullSignUpParams({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.phoneNumber,
  });
  const FullSignUpParams.empty()
    : firstName = '',
      lastName = '',
      username = '',
      phoneNumber = '';
}
