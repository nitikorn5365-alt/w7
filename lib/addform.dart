import 'package:flutter/material.dart';

class Addform extends StatefulWidget {
  const Addform({super.key});

  @override
  State<Addform> createState() => _AddformState();
}

class _AddformState extends State<Addform> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController surnameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  final FocusNode nameFocus = FocusNode();
  final FocusNode surnameFocus = FocusNode();
  final FocusNode numberFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode addressFocus = FocusNode();

  final _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(nameFocus);
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    numberController.dispose();
    emailController.dispose();
    addressController.dispose(); // ✅ เพิ่มตัวที่หายไป
    nameFocus.dispose();
    surnameFocus.dispose();
    numberFocus.dispose();
    emailFocus.dispose();
    addressFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แบบฟอร์มบันทึกข้อมูล'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        margin: EdgeInsets.all(25),
        child: Form(
          key: _formkey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                focusNode: nameFocus,
                maxLength: 30,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("ชื่อ", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกชื่อ';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: surnameController,
                focusNode: surnameFocus,
                maxLength: 30,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("นามสกุล", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกนามสกุล';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: numberController,
                focusNode: numberFocus,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("เบอร์โทรศัพท์", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกเบอร์โทรศัพท์';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: emailController,
                focusNode: emailFocus,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("อีเมล", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกอีเมล';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: addressController,
                focusNode: addressFocus,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("ที่อยู่", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกที่อยู่';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    // ดำเนินการเมื่อข้อมูลถูกต้อง
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('บันทึกข้อมูลเรียบร้อย')),
                    );
                  }
                },
                child: const Text('บันทึกข้อมูล'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
