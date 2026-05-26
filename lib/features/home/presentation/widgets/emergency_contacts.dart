import 'package:flutter/material.dart';
import 'package:women_safety/core/utils/colors.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/core/utils/text_strings.dart';
import 'package:women_safety/features/home/presentation/widgets/contact_cards.dart';

class EmergencyContacts extends StatelessWidget {
  const EmergencyContacts({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSizes.gridViewSpacing),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              AppTexts.quickAccess,
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: dark? AppColors.darkGrey: AppColors.darkerGrey
              ),
            ),
          ),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: AppSizes.gridViewSpacing,
            mainAxisSpacing: AppSizes.gridViewSpacing,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              // Quick help
              ContactCards(dark: dark, title: AppTexts.quickhelp, icon: Icons.health_and_safety, phoneNo: AppTexts.quickhelpContact,),
              // Police
              ContactCards(dark: dark, title: AppTexts.police, icon: Icons.local_police, phoneNo: AppTexts.policeContact,),
              // women helpline
              ContactCards(dark: dark, title: AppTexts.womenHelp, icon: Icons.support_agent, phoneNo: AppTexts.womenHelpContact,),
              // ambulance
              ContactCards(dark: dark, title: AppTexts.ambulance, icon: Icons.emergency, phoneNo: AppTexts.ambulanceContact,),
              // Railway helpline
              ContactCards(dark: dark, title: AppTexts.rpf, icon: Icons.directions_subway, phoneNo: AppTexts.rpfContact,),
              // family & Friends
              ContactCards(dark: dark, title: AppTexts.family, icon: Icons.diversity_1,),
          
            ],
          ),
        ],
      ),
    );
  }
}

