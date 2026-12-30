
  Widget _account() => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const CircleAvatar(
        radius: 42,
        backgroundColor: panel,
        child: Icon(Icons.person, size: 46, color: blue),
      ),
      const SizedBox(height: 18),
      const Text(
        'حساب کاربری',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      const Text(
        'کاربر مهمان',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18, color: Colors.white70),
      ),
      const SizedBox(height: 24),
      _panel(Column(
        children: [
          ListTile(
            leading: const Icon(Icons.person_outline, color: blue),
            title: const Text('ویرایش پروفایل'),
            subtitle: const Text('اطلاعات حساب کاربری'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          const Divider(color: Colors.white12),
          ListTile(
            leading: const Icon(Icons.settings, color: blue),
            title: const Text('تنظیمات حساب'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          const Divider(color: Colors.white12),
          ListTile(
            leading: const Icon(Icons.language, color: blue),
            title: const Text('زبان برنامه'),
            subtitle: const Text('فارسی'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          const Divider(color: Colors.white12),
          ListTile(
            leading: const Icon(Icons.support_agent, color: blue),
            title: const Text('پشتیبانی'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          const Divider(color: Colors.white12),
          ListTile(
            leading: const Icon(Icons.info_outline, color: blue),
            title: const Text('درباره VOLTEX'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ],
      )),
    ],
  );
