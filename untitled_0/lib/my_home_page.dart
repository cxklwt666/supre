import 'package:flutter/material.dart';
import 'package:flutter_cors_image/flutter_cors_image.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: AnimatedOpacity(
        duration: const Duration(milliseconds: 800),
        opacity: 1.0,
        child: Container(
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
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Flutter 开发者',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                    ),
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
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[100],
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          '关注',
                          style: TextStyle(color: Colors.redAccent, fontSize: 16),
                        ),
                      ),
                      const SizedBox(width: 15),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: const BorderSide(color: Colors.redAccent),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CoursePage(),
                            ),
                          );
                        },
                        child: const Text(
                          '私信',
                          style: TextStyle(color: Colors.redAccent, fontSize: 16),
                        ),
                      ),
                      const SizedBox(width: 15),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: const BorderSide(color: Colors.blue),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const CourseListPage()),
                          );
                        },
                        child: const Text(
                          '课程',
                          style: TextStyle(color: Colors.blue, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "爱好",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: 400,
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: const [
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
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class StarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path();

    final p1 = Offset(w * 0.5, 0);
    final p2 = Offset(w * 0.61, h * 0.35);
    final p3 = Offset(w, h * 0.35);
    final p4 = Offset(w * 0.69, h * 0.57);
    final p5 = Offset(w * 0.78, h);
    final p6 = Offset(w * 0.5, h * 0.75);
    final p7 = Offset(w * 0.22, h);
    final p8 = Offset(w * 0.31, h * 0.57);
    final p9 = Offset(0, h * 0.35);
    final p10 = Offset(w * 0.39, h * 0.35);

    path.moveTo(p1.dx, p1.dy);
    path.lineTo(p2.dx, p2.dy);
    path.lineTo(p3.dx, p3.dy);
    path.lineTo(p4.dx, p4.dy);
    path.lineTo(p5.dx, p5.dy);
    path.lineTo(p6.dx, p6.dy);
    path.lineTo(p7.dx, p7.dy);
    path.lineTo(p8.dx, p8.dy);
    path.lineTo(p9.dx, p9.dy);
    path.lineTo(p10.dx, p10.dy);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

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
      case 'todo':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("我的课程"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 30),
            child: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("点击了搜索"),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      //侧面导航栏
      drawer: Drawer(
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
              leading: const Icon(Icons.person, color: Colors.blue),
              title: const Text("个人中心"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("进入个人中心")),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.blue),
              title: const Text("我的收藏"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("查看我的收藏")),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.history, color: Colors.blue),
              title: const Text("使用记录"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("查看使用记录")),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.help_outline, color: Colors.blue),
              title: const Text("帮助与反馈"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("打开帮助与反馈")),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.blue),
              title: const Text("关于"),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("查看关于信息")),
                );
              },
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip("全部"),
                  const SizedBox(width: 8),
                  _buildFilterChip("done"),
                  const SizedBox(width: 8),
                  _buildFilterChip("doing"),
                  const SizedBox(width: 8),
                  _buildFilterChip("todo"),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredCourses.length,
              itemBuilder: (context, index) {
                var item = _filteredCourses[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage('https://picsum.photos/100?random=$index'),
                  ),
                  title: Text(item['title']!),
                  subtitle: Text(item['subtitle']!),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(item['status']!).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      item['status'] == 'done'
                          ? '已完成'
                          : item['status'] == 'doing'
                          ? '进行中'
                          : '未开始',
                      style: TextStyle(color: _getStatusColor(item['status']!)),
                    ),
                  ),

                  //Navigator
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
      ),

      bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        elevation: 8,
        child: IconTheme(
          data: const IconThemeData(color: Colors.white, size: 24, opacity: 0.8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: const Icon(Icons.home),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("当前已在首页"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.grid_view_outlined),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("打开课程列表"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("打开通知"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.person),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("打开设置"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String text) {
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
      onSelected: (value) {
        setState(() {
          _filter = text;
        });
      },
      selectedColor: Colors.blue[100],
    );
  }
}

//路由详情页
class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key, required this.courseName});

  final String courseName;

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

class CoursePage extends StatelessWidget {
  const CoursePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3F51B5),
        title: const Text(
          '商品详情',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildCourseCard(
              title: 'Flutter 实战课程',
              desc: '本课程系统讲解 Flutter 跨平台开发。',
              price: '¥ 199',
            ),
            const SizedBox(height: 16),
            _buildCourseCard(
              title: '微信小程序开发',
              desc: '本课程系统讲解 微信小程序开发。',
              price: '¥ 180',
            ),
            const SizedBox(height: 16),
            _buildCourseCard(title: '', desc: '', price: '¥'),
            const SizedBox(height: 16),
            _buildCourseCard(title: '', desc: '', price: '¥'),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseCard({
    required String title,
    required String desc,
    required String price,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263238),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF757575),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFCDD2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              price,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF44336),
              ),
            ),
          ),
        ],
      ),
    );
  }
}