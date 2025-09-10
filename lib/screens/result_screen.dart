import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/data_model.dart';

class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final data = Provider.of<DataModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Summary')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'HPI Value: ${data.hpiValue ?? "Not Calculated"}',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            Text(
              'HEI Value: ${data.heiValue ?? "Not Calculated"}',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
