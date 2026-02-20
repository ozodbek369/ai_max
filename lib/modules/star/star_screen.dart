import 'package:flutter/material.dart';
import 'star_controller.dart';
import 'star_purchase.dart';

class StarScreen extends StatefulWidget {
  const StarScreen({super.key});

  @override
  State<StarScreen> createState() => _StarScreenState();
}

class _StarScreenState extends State<StarScreen> {
  final StarController starController = StarController();
  late StarController c;
@override
void initState() {
  super.initState();
  c = StarController();
  StarPurchase.init(); // endi c orqali activeTab va changeTab ishlaydi
}

  double sx(BuildContext context) => MediaQuery.of(context).size.width / 402;
  double sy(BuildContext context) => MediaQuery.of(context).size.height / 874;

  @override
  Widget build(BuildContext context) {
    final _sx = sx(context);
    final _sy = sy(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0E101C),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _header(context, _sx, _sy),
              _topTabs(context, _sx, _sy),
              c.activeTab == StarTab.subscription
                  ? _subscriptionSection(context, _sx, _sy)
                  : _packageSection(context, _sx, _sy),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, double _sx, double _sy) {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: 160 * _sy,
          child: Image.asset(
            'assets/images/star_banner.png',
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          left: 12 * _sx,
          top: 12 * _sy,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Image.asset(
              'assets/icons/back.png',
              width: 24 * _sx,
              height: 24 * _sx,
            ),
          ),
        ),
      ],
    );
  }

  Widget _topTabs(BuildContext context, double _sx, double _sy) {
    return Row(
      children: [
        _topButton(
          context,
          title: 'Subscription',
          isLeft: true,
          tab: StarTab.subscription,
        ),
        _topButton(
          context,
          title: 'Star Package',
          isLeft: false,
          tab: StarTab.package,
        ),
      ],
    );
  }

  Widget _topButton(BuildContext context,
    {required String title,
    required bool isLeft,
    required StarTab tab}) {
  final _sx = sx(context);
  final _sy = sy(context);

  return Expanded(
    child: GestureDetector(
      onTap: () {
        setState(() {
          c.changeTab(tab);
        });
      },
      child: Container(
        height: 40 * _sy,
        margin: EdgeInsets.symmetric(horizontal: 1 * _sx),
        child: Stack(
          children: [
            // Gradient stroke
            if (c.activeTab == tab)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: isLeft ? const Radius.circular(25) : Radius.zero,
                      bottomRight: !isLeft ? const Radius.circular(25) : Radius.zero,
                    ),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF2CF7),
                        Color(0xFFFB047B),
                        Color(0xFFFF7EBC),
                        Color(0x66FFFFFF),
                        Color(0xFF49FFE9),
                        Color(0xFF130EFF),
                      ],
                      stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),

            // Ichki container — back color
            Positioned.fill(
              child: Container(
                margin: const EdgeInsets.all(1), // gradient stroke qalinligi
                decoration: BoxDecoration(
                  color: const Color(0xFF0E101C),
                  borderRadius: BorderRadius.only(
                    bottomLeft: isLeft ? const Radius.circular(25) : Radius.zero,
                    bottomRight: !isLeft ? const Radius.circular(25) : Radius.zero,
                  ),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/icons/rate.png',
                        width: 18 * _sx,
                        height: 18 * _sx,
                      ),
                      SizedBox(width: 6 * _sx),
                      Text(
                        title,
                        style: const TextStyle(
                          fontFamily: 'Alexandria',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _subscriptionSection(
      BuildContext context, double _sx, double _sy) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16 * _sx),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 11 * _sy),
          ListView.builder(
            itemCount: c.subscriptions.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 11 * _sy),
                child:
                    _subscriptionCard(context, c.subscriptions[index], _sx, _sy),
              );
            },
          ),
          SizedBox(height: 11 * _sy),
          const Text(
"""📄 Terms & Conditions

Welcome to our AI-powered app! By using the app, you agree to these Terms & Conditions in full. Please read carefully.

1️⃣ Subscription Plans 💎

We offer multiple subscription tiers: Standard, Pro, Premium, Elite, Ultra, VIP.

Each plan provides a set amount of Stars 🌟 for AI generation.

Subscriptions last 30 / 60 / 90 days from activation.

All Stars must be used within your subscription period.

Unused Stars expire at the end of your subscription. ⏰

2️⃣ Star System ✨

Stars are your in-app currency for AI generation tasks.

Subscription Stars: Valid only for 30 / 60 / 90 days according to your plan. Expire after the period ends.

Star Packages: Lifetime validity 🌟, can be used anytime for all AI models and tools.

Usage Priority: Subscription Stars are always used first in tasks.

3️⃣ Payments & Billing 💳

All payments go through Google Play or App Store.

Subscriptions and Star Packages are non-refundable once activated.

Failed payments will prevent service activation. ⚠️

4️⃣ AI Models & Star Costs 🤖

Each AI model consumes Stars based on complexity:

Model	Status
Gen-4.5	❌ Not supported yet
Gen-4 Turbo	✅ Available
Gen-4 Aleph	✅ Available
Veo 3.1 Fast	✅ Available
Veo 3.1	✅ Available
Gen-4 Image	✅ Available
Style Transfer	✅ Available
Upscaling	❌ Not supported yet
Frame Interpolation	✅ Available
Audio STS-v2 / TTS-v2 / TTSE-v2	✅ Available

Make sure you have enough Stars before starting a task. 💡

5️⃣ Content Policy 🛡️

You are fully responsible for all AI-generated content. The following are strictly prohibited:

Violence, extremism, terrorism 🚫

Sexual or explicit content ❌

Fraud, impersonation, or deception ⚠️

Copyright violations or unauthorized use of identities

Deepfake content intended to harm or mislead

We reserve the right to remove harmful content and suspend accounts.

6️⃣ AI Model Limitations ⚠️

Outputs may vary and are not guaranteed to be identical every time.

Templates, thumbnails, and previews may differ from final results.

Some models may be temporarily unavailable due to maintenance or updates.

7️⃣ Refund Policy 💰

Subscriptions are non-refundable once activated.

Star Packages are also non-refundable.

Refund eligibility through Google Play / App Store depends on their policies.

8️⃣ Account Suspension 🚫

Your account may be suspended if you:

Violate these Terms ⚠️

Engage in fraud or payment abuse 💳

Generate prohibited content ❌

Attempt to bypass limits or security systems

Misuse the app in a harmful manner

9️⃣ Data Usage & Privacy 🔒

We may temporarily store prompts, uploads, and generated outputs.

Avoid submitting sensitive personal data.

Content may be used to improve AI only with your consent.

Personal information is handled according to our Privacy Policy.

🔟 Changes to Terms ✍️

We may update these Terms at any time.

Updates will be announced in the app.

Continuing to use the app after changes means you accept the updated Terms.

Questions? Contact our support team via Settings → Support.
Thank you for using our AI system!
""",
            style: TextStyle(
              fontFamily: 'Alexandria',
              fontSize: 13,
              fontWeight: FontWeight.w300,
              color: Colors.white70,
            ),
          ),
          SizedBox(height: 30 * _sy),
        ],
      ),
    );
  }

  Widget _subscriptionCard(BuildContext context, Map<String, dynamic> s,
      double _sx, double _sy) {
    return GestureDetector(
      onTap: () {
        StarPurchase.purchase(s['id']);
      },
      child: Container(
        width: 380 * _sx,
        height: 280 * _sy,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [
            Color(0xFFFE53BB),
            Color(0xFF9E95C4),
            Color(0xFF6AB9CA),
            Color(0xFF09FBD3),
          ]),
        ),
        child: Padding(
          padding: EdgeInsets.all(2 * _sx),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF0E101C),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20 * _sx),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 14 * _sy),

                    /// TITLE + PRICE BLOCK
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s['title'],
                            style: const TextStyle(
                              fontFamily: 'Alexandria',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6 * _sy),
                          Row(
                            children: [
                              Text(
                                s['price'],
                                style: const TextStyle(
                                  fontFamily: 'Alexandria',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 6 * _sx),
                              Text(
                                s['oldPrice'],
                                style: const TextStyle(
                                  fontFamily: 'Alexandria',
                                  fontSize: 13,
                                  color: Color(0xFF94978F),
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              SizedBox(width: 6 * _sx),
                              Text(
                                s['duration'],
                                style: const TextStyle(
                                  fontFamily: 'Alexandria',
                                  fontSize: 13,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 14 * _sy),

                    /// PURCHASE BUTTON
                    Container(
                      width: 340 * _sx,
                      height: 50 * _sy,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFF2CF7),
                            Color(0xFFFB047B),
                            Color(0xFFFF7EBC),
                            Color(0x66FFFFFF),
                            Color(0xFF49FFE9),
                            Color(0xFF130EFF),
                          ],
                          stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
                        ),
                        boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0038FF).withOpacity(0.35),
                          offset: Offset(-_sx * 3, _sy * 3),
                          blurRadius: 5,
                        ),
                        BoxShadow(
                          color: const Color(0xFFF8003B).withOpacity(0.35),
                          offset: Offset(_sx * 3, -_sy * 3),
                          blurRadius: 5,
                        ),
                      ],
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.all(1),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3B3B3B),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          s['cta'],
                          style: TextStyle(
                            fontFamily: 'Alexandria',
                            fontSize: 16 * _sx,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 14 * _sy),

                    /// FEATURES
                    Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20 * _sx),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(
                        s['features'].length,
                        (i) => Padding(
                          padding: EdgeInsets.only(bottom: 10 * _sy),
                          child: Text(
                            s['features'][i],
                            style: const TextStyle(
                              fontFamily: 'Alexandria',
                              fontSize: 13,
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _packageSection(BuildContext context, double _sx, double _sy) {
    return GridView.builder(
      padding: EdgeInsets.all(12 * _sx),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: c.starPackages.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 183 / 155,
      ),
      itemBuilder: (_, i) =>
          _packageCard(context, c.starPackages[i], _sx, _sy),
    );
  }

  Widget _packageCard(BuildContext context, Map<String, dynamic> p,
      double _sx, double _sy) {
    return GestureDetector(
      onTap: () {
        StarPurchase.purchase(p['id']);
      },
      child: Container(
        width: 183 * _sx,
        height: 155 * _sy,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20 * _sx),
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFE53BB),
              Color(0xFF9E95C4),
              Color(0xFF6AB9CA),
              Color(0xFF09FBD3),
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(2 * _sx),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12 * _sx),
            decoration: BoxDecoration(
              color: const Color(0xFF0E101C),
              borderRadius: BorderRadius.circular(20 * _sx),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20 * _sy),

                /// TITLE
                Text(
                  p['title'] ?? '',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Alexandria',
                    fontSize: 16 * _sx,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 15 * _sy),

                /// FEATURES
                Text(
                  p['discount'] != null
                      ? "Save ${p['discount']}"
                      : "Best Value Package",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Alexandria',
                    fontSize: 12 * _sx,
                    color: Colors.white70,
                  ),
                ),

                SizedBox(height: 15 * _sy),

                /// STARS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      p['stars'].toString(),
                      style: TextStyle(
                        fontFamily: 'Alexandria',
                        fontSize: 16 * _sx,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 4 * _sx),
                    Image.asset(
                      'assets/icons/rate.png',
                      width: 16 * _sx,
                      height: 16 * _sx,
                    ),
                  ],
                ),

                SizedBox(height: 15 * _sy),

                /// CTA BUTTON
                Container(
                  width: double.infinity,
                  height: 36 * _sy,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10 * _sx),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFF2CF7),
                        Color(0xFFFB047B),
                        Color(0xFFFF7EBC),
                        Color(0x66FFFFFF),
                        Color(0xFF49FFE9),
                        Color(0xFF130EFF),
                      ],
                      stops: [0, 0.2, 0.37, 0.58, 0.73, 1],
                    ),
                      boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0038FF).withOpacity(0.35),
                      offset: Offset(-_sx * 3, _sy * 3),
                      blurRadius: 5,
                    ),
                    BoxShadow(
                      color: const Color(0xFFF8003B).withOpacity(0.35),
                      offset: Offset(_sx * 3, -_sy * 3),
                      blurRadius: 5,
                    ),
                  ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(1.2 * _sx),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B3B3B),
                        borderRadius: BorderRadius.circular(50 * _sx),
                      ),
                      child: Center(
                        child: Text(
                          "Purchase ${p['price']}",
                          style: TextStyle(
                            fontFamily: 'Alexandria',
                            fontSize: 13 * _sx,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}