import 'package:flutter/material.dart';

class PrivacyTermsScreen extends StatelessWidget {
  const PrivacyTermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sw = size.width;
    final sh = size.height;

    double baseWidth = 402;
    double baseHeight = 874;
    double scaleW(double w) => w * sw / baseWidth;
    double scaleH(double h) => h * sh / baseHeight;

    // Gradient for stroke line
    LinearGradient linearGradient = const LinearGradient(
      colors: [
        Color(0xFFFF2CF7),
        Color(0xFFFB047B),
        Color(0xFFFF7EBC),
        Color(0xFFFFFFFF),
        Color(0xFF49FFE9),
        Color(0xFF130EFF),
      ],
      stops: [0, 0.2, 0.37, 0.58, 0.73, 1.0],
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return const LinearGradient(
                        colors: [Color(0xFFFFFFFF), Color(0xFF999999)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ).createShader(bounds);
                    },
                    child: Text(
                      "Privacy Policy and Terms & Conditions",
                      style: TextStyle(
                        fontFamily: 'Alexandria',
                        fontWeight: FontWeight.w500,
                        fontSize: scaleW(16),
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Positioned(
                  left: scaleW(10),
                  top: scaleH(10),
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset(
                      "assets/icons/back.png",
                      width: scaleW(24),
                      height: scaleH(24),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: scaleH(10)),
            // Gradient line
            Container(
              width: sw,
              height: scaleH(3),
              decoration: BoxDecoration(
                gradient: linearGradient,
              ),
            ),
            SizedBox(height: scaleH(10)),
            // Scrollable text content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: scaleW(10), vertical: scaleH(10)),
                child: Text(
                  """
PRIVACY POLICY !

Effective Date: 16 December 2025
1. Information We Collect
Prompts, uploaded media, and AI-generated outputs.
Device information, app usage data, and analytics.
Optional account information if you create a profile.

2. How We Use Your Information
To provide and improve AI services.
To personalize your experience.
To communicate important updates or notifications.
For research and AI model improvement with user consent.

3. Data Sharing
We do not sell your personal information.
Data may be shared with service providers for app functionality (e.g., cloud storage, analytics).
Only anonymized or aggregated data may be used for research purposes.

4. Data Security
Industry-standard security measures are used to protect your data.
Absolute security cannot be guaranteed.

5. User Control
Manage notifications and preferences in-app.
Account deletion requests can be made via support.

6. Children’s Privacy
App is not intended for users under 13.
No personal information is knowingly collected from children.

7. Data Retention
User data is retained only as long as necessary to provide services.
AI-generated outputs may be temporarily stored for model improvement.

8. Cookies & Analytics
App may use cookies or analytics tools to improve functionality and UX.
No personally identifiable information is tracked without consent.

9. Third-party Services
Integrations (e.g., payment providers, social media) may process data.
Users should refer to third-party privacy policies.

10. Changes to Privacy Policy
Policy may be updated occasionally.
Continued use implies acceptance of updates.

11. Contact Us
Questions or concerns: use in-app support.



TERMS & CONDITIONS !

Effective Date: 1 March 2026
1. Acceptance of Terms
Using this app constitutes agreement to all terms and conditions.

2. Subscription Plans and Star Packages
The app offers various subscriptions (valid 30/60/90 days).
Star Packages are non-refundable and non-expiring.
Useable anytime for supported AI models and tools.

3. Payments & Billing
All payments via Google Play or App Store.
Subscriptions and Star Packages are non-refundable.
Auto-renewal must be managed via app store settings.

4. AI Models & Usage
Each AI task consumes a specific number of Stars.
Users must have sufficient Star balance to generate content.

5. Prohibited Content
Users must not generate:
Violence, extremism, terrorism
Sexual or explicit content
Fraudulent, deceptive, or impersonating content
Copyright infringement or unauthorized identity use
Accounts violating these rules may be suspended.

6. Account Suspension
Misuse, rule violation, or prohibited content may result in suspension.

7. AI Output Limitations
AI-generated results may vary. Templates and previews may differ from final output.

8. Refunds
All purchases are final; refunds depend on Google Play or App Store policies.

9. User Responsibilities
Do not share account credentials.
Avoid submitting sensitive personal information.
Respect other users’ rights.

10. Content Ownership
Users retain ownership of their inputs.
Generated outputs may be temporarily used for AI improvement with consent.

11. Notifications
Notifications provide important alerts and updates.

12. Third-party Links
App may contain links to external sites or services.
We are not responsible for third-party privacy or content.

13. Termination
Users may terminate their account anytime by contacting support.
We may terminate accounts for violations or abuse.

14. Intellectual Property
All app content, logos, designs, and AI models are our property.
Unauthorized use is prohibited.

15. Star Usage Rules
White Stars must be used first.
Yellow Stars are used only when White Stars are insufficient.
For details, check the Star Screen.

16. Limitation of Liability
App use is at your own risk.
We are not liable for indirect or consequential damages.

17. Changes to Terms
Terms may be updated. Continued use constitutes acceptance.

18. Governing Law
Terms governed by laws of your country of registration.

19. Contact Information
Questions or complaints: use in-app support.
""",
                  style: TextStyle(
                    fontFamily: 'Alexandria',
                    fontSize: scaleW(13),
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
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