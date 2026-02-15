import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/task_controller.dart';
import '../widgets/task_list_section.dart';
import '../widgets/add_task_dialog.dart';
class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);
  @override
  State<HomeView> createState() => _HomeViewState();
}
class _HomeViewState extends State<HomeView> {
  int _selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildAppBar(),
          _buildTabBar(),
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }
  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Todo App',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          _buildTab('Home', 0),
          const SizedBox(width: 32),
          _buildTab('Pending', 1),
          const SizedBox(width: 32),
          _buildTab('Completed', 2),
        ],
      ),
    );
  }
  Widget _buildTab(String label, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? Colors.black : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }
  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: _selectedTab == 0 ? _buildAllTasks() : _buildFilteredView(),
    );
  }
  Widget _buildAllTasks() {
    return Consumer<TaskController>(
      builder: (context, controller, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 340,
                height: MediaQuery.of(context).size.height - 240,
                child: TaskListSection(
                  title: 'Tasks',
                  count: controller.totalCount,
                  tasks: controller.allTasks,
                  badgeColor: Colors.blue,
                  onToggleTask: (id) => controller.toggleTaskCompletion(id),
                  onDeleteTask: (id) => controller.deleteTask(id),
                ),
              ),
              SizedBox(
                width: 340,
                height: MediaQuery.of(context).size.height - 240,
                child: TaskListSection(
                  title: 'Pending',
                  count: controller.pendingCount,
                  tasks: controller.pendingTasks,
                  badgeColor: const Color(0xFFFF6B6B),
                  onToggleTask: (id) => controller.toggleTaskCompletion(id),
                  onDeleteTask: (id) => controller.deleteTask(id),
                ),
              ),
              SizedBox(
                width: 340,
                height: MediaQuery.of(context).size.height - 240,
                child: TaskListSection(
                  title: 'Completed',
                  count: controller.completedCount,
                  tasks: controller.completedTasks,
                  badgeColor: const Color(0xFF4ECDC4),
                  onToggleTask: (id) => controller.toggleTaskCompletion(id),
                  onDeleteTask: (id) => controller.deleteTask(id),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _buildFilteredView() {
    return Consumer<TaskController>(
      builder: (context, controller, child) {
        final tasks = _selectedTab == 1
            ? controller.pendingTasks
            : controller.completedTasks;
        final count = _selectedTab == 1
            ? controller.pendingCount
            : controller.completedCount;
        final badgeColor = _selectedTab == 1
            ? const Color(0xFFFF6B6B)
            : const Color(0xFF4ECDC4);
        final title = _selectedTab == 1 ? 'Pending' : 'Completed';
        return SingleChildScrollView(
          child: SizedBox(
            width: 340,
            height: MediaQuery.of(context).size.height - 240,
            child: TaskListSection(
              title: title,
              count: count,
              tasks: tasks,
              badgeColor: badgeColor,
              onToggleTask: (id) => controller.toggleTaskCompletion(id),
              onDeleteTask: (id) => controller.deleteTask(id),
            ),
          ),
        );
      },
    );
  }
  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () async {
        final result = await showDialog(
          context: context,
          builder: (context) => const AddTaskDialog(),
        );

        if (result != null && mounted) {
          context.read<TaskController>().addTask(result);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Task added successfully'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      },
      backgroundColor: Colors.black,
      child: const Icon(Icons.add, color: Colors.white),
    );
  }
}