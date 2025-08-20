import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static String screenRouter = "/login";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "اهلا بكم مرة اخرى في تطبيق ",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  "نتيجة",
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),
            TextFormField(
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.all(5),
                border: UnderlineInputBorder(),
                labelText: 'البريد الأليكتروني',
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.all(5),
                border: UnderlineInputBorder(),
                labelText: 'الرمز السري',
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "نسيت الرقم السري",
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 20),
            BuildButton(
              title: "دخول",
              bgColor: Theme.of(context).colorScheme.primary,
              textColor: Theme.of(context).colorScheme.onPrimary,
            ),
            const SizedBox(height: 10),
            BuildButton(
              title: "تسجيل",
              bgColor: Theme.of(context).colorScheme.outline,
              textColor: Theme.of(context).colorScheme.onPrimary,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "او سجل عبر",
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: BuildButton(
                          title: "GOOGLE",
                          bgColor: Theme.of(context).colorScheme.outline,
                          textColor: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: BuildButton(
                          title: "FACEBOOK",
                          bgColor: Theme.of(context).colorScheme.outline,
                          textColor: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BuildButton extends StatelessWidget {
  final String title;
  final Color bgColor;
  final Color textColor;
  const BuildButton({
    super.key,
    required this.title,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        padding: EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(color: textColor),
      ),
    );
  }
}
