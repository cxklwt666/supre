import 'package:flutter/material.dart';
import 'package:flutter_cors_image/flutter_cors_image.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primaryColor: const Color(0xFF68B281),
        colorScheme: const ColorScheme(
          primary: Color(0xFF68B281),
          onPrimary: Colors.white,
          secondary: Color(0xFF85C4E9),
          onSecondary: Colors.blue,
          surface: Color(0xFFF8FBF9),
          onSurface: Color(0xFF2C3E4F),
          background: Color(0xFFF8FBF9),
          onBackground: Color(0xFF2C3E4F),
          error: Color(0xFFE57373),
          onError: Colors.white,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const MainBottomNavPage(),
    );
  }
}

// ================= 底部导航栏主页面 =================
class MainBottomNavPage extends StatefulWidget {
  const MainBottomNavPage({super.key});

  @override
  State<MainBottomNavPage> createState() => _MainBottomNavPageState();
}

class _MainBottomNavPageState extends State<MainBottomNavPage> {
  int _currentIndex = 0;

  // 页面列表
  final List<Widget> _pages = [
    const PersonalPage(),
    const CourseListPage(),
    const ShopPage(),
  ];

  // 切换页面的方法
  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 全局抽屉菜单（三条杠）
      drawer: const GlobalDrawer(),
      // 动态 AppBar
      appBar: AppBar(
        title: Text(_getAppBarTitle()),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        // 课程列表页显示搜索图标
        actions: _currentIndex == 1
            ? [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("搜索功能开发中"),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          ),
        ]
            : null,
      ),
      // 主体内容 - 根据当前索引显示对应页面
      body: _pages[_currentIndex],
      // 底部导航栏
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '个人主页',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: '我的课程',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: '商品详情',
          ),
        ],
      ),
    );
  }

  // 根据索引获取 AppBar 标题
  String _getAppBarTitle() {
    switch (_currentIndex) {
      case 0:
        return '手机编程应用';
      case 1:
        return '我的课程';
      case 2:
        return '商品详情';
      default:
        return '首页';
    }
  }
}

// ================= 全局抽屉菜单（三条杠） =================
class GlobalDrawer extends StatelessWidget {
  const GlobalDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 30, color: Colors.blue),
                ),
                SizedBox(height: 12),
                Text(
                  "lwt",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                SizedBox(height: 4),
                Text(
                  "1114657767@qq.com",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.person, color: Colors.blue),
            title: Text("个人中心"),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("进入个人中心")),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.favorite, color: Colors.blue),
            title: Text("我的收藏"),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("查看我的收藏")),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.history, color: Colors.blue),
            title: Text("使用记录"),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("查看使用记录")),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.help_outline, color: Colors.blue),
            title: Text("帮助与反馈"),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("打开帮助与反馈")),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.info_outline, color: Colors.blue),
            title: Text("关于"),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("查看关于信息")),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ================= 个人主页 =================
class PersonalPage extends StatelessWidget {
  const PersonalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage("https://picsum.photos/1080/1920"),
          fit: BoxFit.cover,
          opacity: 0.55,
        ),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipPath(
                clipper: StarClipper(),
                child: CustomNetworkImage(
                  url: 'https://www.helloimg.com/i/2026/04/29/69f166c6383d8.jpeg',
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'lwt',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Flutter 开发者',
                style: TextStyle(fontSize: 18, color: Colors.black87),
              ),
              const SizedBox(height: 25),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone, color: Colors.redAccent),
                  SizedBox(width: 5),
                  Text('182xxxxxxx'),
                  SizedBox(width: 25),
                  Icon(Icons.email, color: Colors.redAccent),
                  SizedBox(width: 5),
                  Text('1114657767@qq.com'),
                ],
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("关注功能开发中")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[100],
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('关注', style: TextStyle(color: Colors.redAccent, fontSize: 16)),
                  ),
                  const SizedBox(width: 15),
                  OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("私信功能开发中")),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.redAccent),
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('私信', style: TextStyle(color: Colors.redAccent, fontSize: 16)),
                  ),
                  const SizedBox(width: 15),
                  OutlinedButton(
                    onPressed: () {
                      // 切换到课程列表页（索引1）
                      final state = context.findAncestorStateOfType<_MainBottomNavPageState>();
                      if (state != null) {
                        state._onTabTapped(1);
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.blue),
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('课程', style: TextStyle(color: Colors.blue, fontSize: 16)),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Text('爱好', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              const Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  Chip(label: Text("Flutter")),
                  Chip(label: Text("Dart")),
                  Chip(label: Text("游戏")),
                  Chip(label: Text("音乐")),
                  Chip(label: Text("美食")),
                  Chip(label: Text("运动")),
                  Chip(label: Text("阅读")),
                  Chip(label: Text("旅游")),
                  Chip(label: Text("摄影")),
                  Chip(label: Text("编程")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= 五角星裁剪器 =================
class StarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path();

    path.moveTo(w * 0.5, 0);
    path.lineTo(w * 0.61, h * 0.35);
    path.lineTo(w, h * 0.35);
    path.lineTo(w * 0.69, h * 0.57);
    path.lineTo(w * 0.78, h);
    path.lineTo(w * 0.5, h * 0.75);
    path.lineTo(w * 0.22, h);
    path.lineTo(w * 0.31, h * 0.57);
    path.lineTo(0, h * 0.35);
    path.lineTo(w * 0.39, h * 0.35);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// ================= 课程列表 =================
class CourseListPage extends StatefulWidget {
  const CourseListPage({super.key});

  @override
  State<CourseListPage> createState() => _CourseListPageState();
}

class _CourseListPageState extends State<CourseListPage> {
  final List<Map<String, String>> courses = const [
    {'title': 'Flutter入门', 'subtitle': '第1课 · 已完成', 'status': 'done'},
    {'title': 'Dart语言基础', 'subtitle': '第2课 · 已完成', 'status': 'done'},
    {'title': 'Widget组件体系', 'subtitle': '第3课 · 已完成', 'status': 'done'},
    {'title': '布局进阶', 'subtitle': '第4课 · 进行中', 'status': 'doing'},
    {'title': '图片与占位图', 'subtitle': '第5课 · 进行中', 'status': 'doing'},
    {'title': 'Stack层叠布局', 'subtitle': '第6课 · 未开始', 'status': 'todo'},
    {'title': 'List与ListView', 'subtitle': '第7课 · 未开始', 'status': 'todo'},
    {'title': '页面导航与路由', 'subtitle': '第8课 · 未开始', 'status': 'todo'},
  ];

  String _filter = '全部';

  List<Map<String, String>> get _filteredCourses {
    if (_filter == '全部') return courses;
    return courses.where((c) => c['status'] == _filter).toList();
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'done':
        return Colors.green;
      case 'doing':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 筛选芯片
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              _buildChip("全部"),
              const SizedBox(width: 8),
              _buildChip("done"),
              const SizedBox(width: 8),
              _buildChip("doing"),
              const SizedBox(width: 8),
              _buildChip("todo"),
            ],
          ),
        ),
        // 课程列表
        Expanded(
          child: ListView.builder(
            itemCount: _filteredCourses.length,
            itemBuilder: (context, index) {
              final item = _filteredCourses[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage('https://picsum.photos/100?random=$index'),
                ),
                title: Text(item['title']!),
                subtitle: Text(item['subtitle']!),
                trailing: Chip(
                  label: Text(
                    item['status'] == 'done'
                        ? '已完成'
                        : item['status'] == 'doing'
                        ? '进行中'
                        : '未开始',
                    style: TextStyle(color: _getStatusColor(item['status']!)),
                  ),
                  backgroundColor: _getStatusColor(item['status']!).withOpacity(0.1),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CourseDetailPage(courseName: item['title']!),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildChip(String text) {
    return FilterChip(
      label: Text(
        text == "done"
            ? "已完成"
            : text == "doing"
            ? "进行中"
            : text == "todo"
            ? "未开始"
            : text,
      ),
      selected: _filter == text,
      onSelected: (_) => setState(() => _filter = text),
      selectedColor: Colors.blue[100],
    );
  }
}

// 课程详情页
class CourseDetailPage extends StatelessWidget {
  final String courseName;
  const CourseDetailPage({super.key, required this.courseName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(courseName),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text(
          "课程：$courseName",
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ================= 商品详情页 =================
class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildCard('Flutter 实战课程', '本课程系统讲解 Flutter 跨平台开发。', '¥ 199'),
        const SizedBox(height: 16),
        _buildCard('微信小程序开发', '本课程系统讲解 微信小程序开发。', '¥ 180'),
        const SizedBox(height: 16),
        _buildCard('React Native 入门', '跨平台开发新选择，一套代码多端运行。', '¥ 210'),
        const SizedBox(height: 16),
        _buildCard('Vue 3 企业级开发', '全面掌握 Vue 3 全家桶。', '¥ 169'),
      ],
    );
  }

  Widget _buildCard(String title, String desc, String price) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(desc, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                price,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}