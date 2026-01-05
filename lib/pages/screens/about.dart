import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_example/providers/academic_provider.dart';
import 'package:provider_example/providers/profile_provider.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() {
      context.read<ProfileProvider>().fetchProfile();
      context.read<AcademicProvider>().fetchAcademic();
    });
  }
  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfileProvider>();
    final academic = context.watch<AcademicProvider>();
    final isRefreshing = profile.refreshing || academic.refreshing;
    return Scaffold(
      body: SafeArea(
        child: isRefreshing ? Center(child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
          ],
        )) : Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Ini About Page'),
              profile.profile != null ? Text('Halo, ${profile.profile!['name']} - ${profile.profile!['nim']}') : Text('Data gagal diambil'),
              SizedBox(height: 5,),
              academic.academic != null ? Text('${academic.academic!['program']} - Semester ${academic.academic!['semester']}') : Text('Data gagal diambil'),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){
                context.read<ProfileProvider>().fetchProfile(forceRefresh: true);
                context.read<AcademicProvider>().fetchAcademic(forceRefresh: true);
              }, child: Text('Refresh'), style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white
              ),)
            ],
          ),
        ),
      ),
    );
  }
}
