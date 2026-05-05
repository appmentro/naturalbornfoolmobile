import 'package:flutter/material.dart';

class PrivacyNoticePage extends StatelessWidget {
  const PrivacyNoticePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Notice'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PRIVACY NOTICE',
              style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            // const SizedBox(height: 8),
            // Text(
            //   'Last updated September 6, 2025',
            //   style: textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
            // ),
            const SizedBox(height: 16),
            Text(
              'Thank you for choosing to be part of our community at Invictus Interactive, LLC ("Company," "we," "us," or "our"). '
              'We are committed to protecting your personal information and your right to privacy. '
              'If you have any questions or concerns about this privacy notice or our practices with regard to your personal information, '
              'please contact us at naturalbornfool2024@gmail.com.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'This privacy notice describes how we might use your information if you:\n'
              'The purpose of this privacy notice is to explain to you in the clearest way possible what information we collect, '
              'how we use it, and what rights you have in relation to it. If there are any terms in this privacy notice that you do not agree with, '
              'please discontinue use of our Services immediately.\n\n'
              'Please read this privacy notice carefully, as it will help you understand what we do with the information that we collect.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('TABLE OF CONTENTS', textTheme),
            _buildBulletList([
              '1. WHAT INFORMATION DO WE COLLECT?',
              '2. HOW DO WE USE YOUR INFORMATION?',
              '3. WILL YOUR INFORMATION BE SHARED WITH ANYONE?',
              '4. WHO WILL YOUR INFORMATION BE SHARED WITH?',
              '5. DO WE USE COOKIES AND OTHER TRACKING TECHNOLOGIES?',
              '6. HOW DO WE HANDLE YOUR SOCIAL LOGINS?',
              '7. WHAT IS OUR STANCE ON THIRD-PARTY WEBSITES?',
              '8. HOW LONG DO WE KEEP YOUR INFORMATION?',
              '9. HOW DO WE KEEP YOUR INFORMATION SAFE?',
              '10. DO WE COLLECT INFORMATION FROM MINORS?',
              '11. WHAT ARE YOUR PRIVACY RIGHTS?',
              '12. CONTROLS FOR DO-NOT-TRACK FEATURES',
              '13. DO CALIFORNIA RESIDENTS HAVE SPECIFIC PRIVACY RIGHTS?',
              '14. DO WE MAKE UPDATES TO THIS NOTICE?',
              '15. HOW CAN YOU CONTACT US ABOUT THIS NOTICE?',
              '16. HOW CAN YOU REVIEW, UPDATE OR DELETE THE DATA WE COLLECT FROM YOU?',
            ], textTheme),
            const SizedBox(height: 24),

            // Section 1
            _buildSectionTitle('1. WHAT INFORMATION DO WE COLLECT?', textTheme),
            _buildParagraph(
              'Personal information you disclose to us\n\n'
              'In Short: We collect personal information that you provide to us.\n\n'
              'We collect personal information that you voluntarily provide to us when you register on the express an interest in obtaining '
              'information about us or our products and Services, when you participate in activities on the (such as by posting messages in '
              'our online forums or entering competitions, contests or giveaways) or otherwise when you contact us.\n\n'
              'The personal information that we collect depends on the context of your interactions with us and the , the choices you make and '
              'the products and features you use. The personal information we collect may include the following:\n\n'
              'Personal Information Provided by You. We collect names; email addresses; mailing addresses; usernames; passwords; and other similar information.\n\n'
              'Social Media Login Data. We may provide you with the option to register with us using your existing social media account details, '
              'like your Facebook, Twitter or other social media account. If you choose to register in this way, we will collect the information '
              'described in the section called "HOW DO WE HANDLE YOUR SOCIAL LOGINS?" below.\n\n'
              'All personal information that you provide to us must be true, complete and accurate, and you must notify us of any changes to such personal information.',
              textTheme,
            ),
            // Repeat _buildSectionTitle + _buildParagraph for other sections
            // ...
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Text(title, style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildParagraph(String text, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(text, style: textTheme.bodyMedium),
    );
  }

  Widget _buildBulletList(List<String> items, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:
          items.map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text(item, style: textTheme.bodyMedium)),
                ],
              ),
            );
          }).toList(),
    );
  }
}
