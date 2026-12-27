import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BabaLabshApp());
}

const Color royalPurple = Color(0xFF260044);
const Color darkPurple = Color(0xFF150026);
const Color brightPurple = Color(0xFF7900D8);
const Color royalGold = Color(0xFFFFC52E);

class BabaLabshApp extends StatelessWidget {
  const BabaLabshApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'صانع تطبيقات بابا لبش',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brightPurple,
          brightness: Brightness.dark,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

BoxDecoration pageBackground() {
  return const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[
        Color(0xFF43006B),
        darkPurple,
        Color(0xFF21003B),
      ],
    ),
  );
}

Widget brandHeader() {
  return const Column(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Icon(Icons.workspace_premium, color: royalGold, size: 82),
      SizedBox(height: 4),
      Text(
        'صانع تطبيقات',
        style: TextStyle(
          color: royalGold,
          fontSize: 26,
          fontWeight: FontWeight.w900,
        ),
      ),
      Text(
        '【 بابا لبش 】',
        style: TextStyle(
          color: royalGold,
          fontSize: 29,
          fontWeight: FontWeight.w900,
        ),
      ),
    ],
  );
}

Widget goldButton({
  required String label,
  required VoidCallback? onPressed,
  IconData icon = Icons.arrow_forward,
}) {
  return SizedBox(
    width: double.infinity,
    height: 56,
    child: ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.black),
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 19,
          fontWeight: FontWeight.w900,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: royalGold,
        disabledBackgroundColor: Colors.grey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(17),
        ),
      ),
    ),
  );
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: pageBackground(),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: <Widget>[
                    brandHeader(),
                    const SizedBox(height: 28),
                    const Icon(Icons.lock_outline, color: royalGold, size: 60),
                    const SizedBox(height: 12),
                    const Text(
                      'أدخل كلمة المرور للدخول',
                      style: TextStyle(fontSize: 19),
                    ),
                    const SizedBox(height: 18),
                    const TextField(
                      obscureText: true,
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: 'كلمة المرور',
                        hintStyle: TextStyle(color: Colors.black54),
                        prefixIcon: Icon(Icons.lock, color: royalPurple),
                      ),
                    ),
                    const SizedBox(height: 18),
                    goldButton(
                      label: 'دخول',
                      icon: Icons.key,
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) =>
                                const HomePage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) =>
                                const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text('إنشاء حساب جديد'),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'هذه واجهة أولية. تفعيل الحسابات الحقيقية يحتاج خادمًا آمنًا.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 12),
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
}

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إنشاء حساب جديد')),
        body: Container(
          decoration: pageBackground(),
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: <Widget>[
              brandHeader(),
              const SizedBox(height: 24),
              const _InputField(label: 'اسم المستخدم', icon: Icons.person),
              const SizedBox(height: 12),
              const _InputField(
                label: 'رقم الهاتف',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              const _InputField(
                label: 'كلمة المرور',
                icon: Icons.lock,
                isSecret: true,
              ),
              const SizedBox(height: 12),
              const _InputField(
                label: 'تأكيد كلمة المرور',
                icon: Icons.lock_outline,
                isSecret: true,
              ),
              const SizedBox(height: 22),
              goldButton(
                label: 'تسجيل حساب',
                icon: Icons.person_add,
                onPressed: () {
                  showMessage(
                    context,
                    'يلزم ربط خدمة حسابات لتفعيل التسجيل الحقيقي.',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.label,
    required this.icon,
    this.isSecret = false,
    this.keyboardType,
  });

  final String label;
  final IconData icon;
  final bool isSecret;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isSecret,
      keyboardType: keyboardType,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: label,
        hintStyle: const TextStyle(color: Colors.black54),
        prefixIcon: Icon(icon, color: royalPurple),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('صانع تطبيقات بابا لبش'),
          actions: <Widget>[
            IconButton(
              onPressed: () {
                showMessage(context, 'لا توجد إشعارات جديدة.');
              },
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        drawer: Drawer(
          child: Container(
            decoration: pageBackground(),
            child: ListView(
              children: <Widget>[
                DrawerHeader(child: Center(child: brandHeader())),
                const ListTile(
                  leading: Icon(Icons.home),
                  title: Text('الرئيسية'),
                ),
                const ListTile(
                  leading: Icon(Icons.person),
                  title: Text('حسابي'),
                ),
                const ListTile(
                  leading: Icon(Icons.help_outline),
                  title: Text('المساعدة'),
                ),
              ],
            ),
          ),
        ),
        body: Container(
          decoration: pageBackground(),
          child: ListView(
            padding: const EdgeInsets.all(17),
            children: <Widget>[
              brandHeader(),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: royalPurple,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: royalGold, width: 2),
                ),
                child: const Row(
                  children: <Widget>[
                    Icon(Icons.android, color: Colors.lightGreenAccent, size: 48),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'اصنع تطبيقك بسهولة واحترافية',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: royalGold,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Icon(Icons.build, color: royalGold, size: 38),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 13,
                crossAxisSpacing: 13,
                childAspectRatio: 1.08,
                children: <Widget>[
                  _FeatureTile(
                    title: 'رفع ملف ZIP',
                    subtitle: 'اختيار مشروعك',
                    icon: Icons.upload_file,
                    color: Colors.blue,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              const UploadPage(),
                        ),
                      );
                    },
                  ),
                  _FeatureTile(
                    title: 'متابعة البناء',
                    subtitle: 'حالة إنشاء APK',
                    icon: Icons.rocket_launch,
                    color: Colors.green,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              const BuildPage(),
                        ),
                      );
                    },
                  ),
                  _FeatureTile(
                    title: 'حسابات المستخدمين',
                    subtitle: 'حسابك الشخصي',
                    icon: Icons.groups,
                    color: Colors.deepOrange,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (BuildContext context) =>
                              const RegisterPage(),
                        ),
                      );
                    },
                  ),
                  _FeatureTile(
                    title: 'قناة تيليجرام',
                    subtitle: 'تابع آخر الأخبار',
                    icon: Icons.ondemand_video,
                    color: Colors.pink,
                    onTap: () {
                      showMessage(
                        context,
                        'يلزم إضافة رابط القناة وربط التحقق عبر خادم.',
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                '⭐ أهلاً بك في صانع تطبيقات بابا لبش\nمعًا نصنع تطبيقات أفضل',
                textAlign: TextAlign.center,
                style: TextStyle(color: royalGold, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: royalGold),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, color: Colors.white, size: 42),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  String? selectedName;
  int? selectedSize;

  Future<void> chooseZip() async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: <String>['zip'],
    );

    if (!mounted || result == null || result.files.isEmpty) {
      return;
    }

    setState(() {
      selectedName = result.files.single.name;
      selectedSize = result.files.single.size;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String sizeLabel = selectedSize == null
        ? '-'
        : '${(selectedSize! / 1048576).toStringAsFixed(2)} ميجابايت';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('رفع ملف ZIP')),
        body: Container(
          decoration: pageBackground(),
          padding: const EdgeInsets.all(18),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 30,
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5EDFF),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: brightPurple, width: 2),
                ),
                child: const Column(
                  children: <Widget>[
                    Icon(Icons.cloud_upload, color: brightPurple, size: 68),
                    SizedBox(height: 8),
                    Text(
                      'اختر ملف ZIP من جهازك',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'ملف مضغوط يحتوي على مشروع التطبيق',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: chooseZip,
                  icon: const Icon(Icons.folder_open),
                  label: const Text('اختيار الملف'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brightPurple,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: DefaultTextStyle(
                  style: const TextStyle(color: Colors.black, fontSize: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'معلومات الملف:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 7),
                      Text('الاسم: ${selectedName ?? '-'}'),
                      Text('الحجم: $sizeLabel'),
                      const Text('النوع: ZIP'),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              goldButton(
                label: 'متابعة إلى البناء',
                icon: Icons.settings,
                onPressed: selectedName == null
                    ? null
                    : () {
                        showMessage(
                          context,
                          'تم اختيار الملف. يلزم ربط خادم البناء لإرسال المشروع وإنشاء APK.',
                        );
                      },
              ),
              const SizedBox(height: 8),
              const Text(
                'اختيار الملف يعمل. البناء الفعلي يحتاج ربط خادم البناء.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BuildPage extends StatelessWidget {
  const BuildPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('متابعة البناء')),
        body: Container(
          decoration: pageBackground(),
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(Icons.settings, size: 96, color: Colors.lightBlueAccent),
              SizedBox(height: 18),
              Text(
                'حالة إنشاء التطبيق',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'ستظهر حالة البناء ورابط تحميل APK بعد ربط خادم البناء بحساب GitHub.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              SizedBox(height: 24),
              LinearProgressIndicator(
                value: 0,
                color: Colors.lightBlueAccent,
                backgroundColor: brightPurple,
              ),
              SizedBox(height: 15),
              Text(
                'بانتظار ربط خدمة البناء',
                style: TextStyle(color: royalGold, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
