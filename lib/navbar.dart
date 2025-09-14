import 'package:carbonsetu/verification_status.dart';
import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'submit_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
class Navbar extends StatefulWidget {
	@override
	_NavbarState createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
	int _selectedIndex = 0;

		static final List<Widget> _screens = <Widget>[
			CarbonSetuDashboard(),
			SubmitScreen(),
			SubmissionHistoryPage(),
      ProfileScreen(),
			VerificationStatusScreen()
		];

	void _onItemTapped(int index) {
		setState(() {
			_selectedIndex = index;
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: _screens[_selectedIndex],
			bottomNavigationBar: BottomNavigationBar(
				items: const <BottomNavigationBarItem>[
					BottomNavigationBarItem(
						icon: Icon(Icons.home),
						label: 'Home',
					),
					BottomNavigationBarItem(
						icon: Icon(Icons.send),
						label: 'Submit',
					),
					BottomNavigationBarItem(
						icon: Icon(Icons.history),
						label: 'History',
					),
					BottomNavigationBarItem(
						icon: Icon(Icons.person),
						label: 'Profile',
					),
					BottomNavigationBarItem(
						icon: Icon(Icons.verified),
						label: 'Verification',
					),
				],
				currentIndex: _selectedIndex,
				onTap: _onItemTapped,
				selectedItemColor: Colors.blue,
				unselectedItemColor: Colors.grey,
			),
		);
	}
}
