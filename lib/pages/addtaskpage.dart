import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:lottie/lottie.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sarasari_saokat/constants/urls.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final _formKey = GlobalKey<FormState>();

  String? selectedBlock;
  String? selectedGP;
  String? selectedBooth;
  String? awasStatus = 'Yes';

  List<Map<String, dynamic>> blocks = [];
  List<Map<String, dynamic>> gps = [];
  List<Map<String, dynamic>> booths = [];

  final headName = TextEditingController();
  final mobile = TextEditingController();
  final aadhaar = TextEditingController();
  final voter = TextEditingController();
  final guardian = TextEditingController();
  final remarks = TextEditingController();
  final laxmi = TextEditingController();
  final khadyasathi = TextEditingController();
  final saraswati = TextEditingController();
  final bidhaba = TextEditingController();
  final bardhakko = TextEditingController();

  List<Map<String, String>> familyMembers = [];
  File? selectedImage;
  bool isSubmitting = false;

  @override
  void initState() {
    super.initState();
    fetchBlocks();
  }

  Future<Map<String, String>> _getAuthHeader() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';
    return {'Authorization': 'Bearer $token'};
  }

  Future<void> fetchBlocks() async {
    setState(() => isSubmitting = true);
    final headers = await _getAuthHeader();
    final res = await http.get(Uri.parse(Appurls.getblocks), headers: headers);
    if (res.statusCode == 200) {
      setState(() {
        blocks = List<Map<String, dynamic>>.from(jsonDecode(res.body));
      });
    }
    setState(() => isSubmitting = false);
  }

  Future<void> fetchGPs(String blockId) async {
    setState(() => isSubmitting = true);
    final headers = await _getAuthHeader();
    final res = await http.get(Uri.parse("${Appurls.getgps}?block_id=$blockId"), headers: headers);
    if (res.statusCode == 200) {
      setState(() {
        gps = List<Map<String, dynamic>>.from(jsonDecode(res.body));
      });
    }
    setState(() => isSubmitting = false);
  }

  Future<void> fetchBooths(String gpId) async {
    setState(() => isSubmitting = true);
    final headers = await _getAuthHeader();
    final res = await http.get(Uri.parse("${Appurls.getbooths}?gp_id=$gpId"), headers: headers);
    if (res.statusCode == 200) {
      setState(() {
        booths = List<Map<String, dynamic>>.from(jsonDecode(res.body));
      });
    }
    setState(() => isSubmitting = false);
  }

  Future<void> pickImage() async {
    await Permission.camera.request();
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => selectedImage = File(picked.path));
    }
  }

  void openFamilyDialog() {
    final nameController = TextEditingController();
    final ageController = TextEditingController();
    final aadharController = TextEditingController();
    final voterController = TextEditingController();
    String relation = 'Father';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name',border: OutlineInputBorder())),
              SizedBox(height: 8,),
              TextField(controller: ageController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Age', border: OutlineInputBorder())),
              SizedBox(height: 8,),
              TextField(controller: aadharController, decoration: const InputDecoration(labelText: 'Aadhar No',border: OutlineInputBorder())),
              SizedBox(height: 8,),
              TextField(controller: voterController, decoration: const InputDecoration(labelText: 'Voter No',border: OutlineInputBorder())),
              SizedBox(height: 8,),
              DropdownButtonFormField<String>(
                value: relation,
                decoration: const InputDecoration(labelText: 'Relation',border: OutlineInputBorder()),
                items: ['Father', 'Mother', 'Spouse', 'Son', 'Daughter']
                    .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                    .toList(),
                onChanged: (val) => setState(() => relation = val!),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 87, vertical: 2),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white),
                onPressed: () {
                  if (nameController.text.trim().isNotEmpty) {
                    setState(() => familyMembers.add({
                          'name': nameController.text.trim(),
                          'age': (int.tryParse(ageController.text.trim()) ?? 0).toString(),
                          'relation': relation,
                          'aadhar': aadharController.text.trim(),
                          'voter': voterController.text.trim(),
                        }));
                    Navigator.pop(context);
                  }
                },
                child: const Text("Add"),
              )
            ],
          ),
        ),
      ),
    );
  }


  Future<void> submitForm() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => isSubmitting = true);

    var uri = Uri.parse(Appurls.addbeneficery);
    final headers = await _getAuthHeader();

    var request = http.MultipartRequest('POST', uri);
    request.headers.addAll(headers);

    request.fields['block'] = selectedBlock!;
    request.fields['gp'] = selectedGP!;
    request.fields['booth'] = selectedBooth!;
    request.fields['head_name'] = headName.text;
    request.fields['mobile_no'] = mobile.text;
    request.fields['aadhaar_no'] = aadhaar.text;
    request.fields['voter_no'] = voter.text;
    request.fields['guardian_name'] = guardian.text;
    request.fields['awas_plus'] = awasStatus!;
    request.fields['laxmi'] = laxmi.text;
    request.fields['khadyasathi'] = khadyasathi.text;
    request.fields['saraswati'] = saraswati.text;
    request.fields['bidhaba'] = bidhaba.text;
    request.fields['bardhakko'] = bardhakko.text;
    request.fields['remarks'] = remarks.text;

    request.fields['family_members'] = jsonEncode(familyMembers);
    // for (int i = 0; i < familyMembers.length; i++) {
    //   request.fields['family_members[$i][name]'] = familyMembers[i]['name']!;
    //   // request.fields['family_members[$i][relation]'] = familyMembers[i]['relation']!;
    // }

    if (selectedImage != null) {
      final mimeTypeData = lookupMimeType(selectedImage!.path)!.split('/');
      request.files.add(
        await http.MultipartFile.fromPath(
          'photo',
          selectedImage!.path,
          contentType: MediaType(mimeTypeData[0], mimeTypeData[1]),
        ),
      );
    }

    try {
      final response = await request.send();
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Task submitted successfully")),
        );
      } else {
        final responseBody = await response.stream.bytesToString();

        print(responseBody);
        print(request.fields);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Submission failed ")),
          
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: \$e")),
      );
    } finally {
      setState(() => isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final schemeField = (String label, TextEditingController c) => TextFormField(
          controller: c,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: "$label Benefited Count", border: OutlineInputBorder()),
          validator: (val) => val!.isEmpty ? 'Required' : null,
        );

    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Stack(
        children: [
          Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                DropdownSearch<String>(
                  items: blocks.map((e) => e['name'].toString()).toList(),
                  selectedItem: selectedBlock != null ? blocks.firstWhere((e) => e['id'].toString() == selectedBlock)['name'] : null,
                  dropdownDecoratorProps: const DropDownDecoratorProps(dropdownSearchDecoration: InputDecoration(labelText: "Block",border: OutlineInputBorder())),
                  onChanged: (val) {
                    final block = blocks.firstWhere((e) => e['name'] == val);
                    setState(() {
                      selectedBlock = block['id'].toString();
                      selectedGP = null;
                      selectedBooth = null;
                      gps = [];
                      booths = [];
                    });
                    fetchGPs(block['id'].toString());
                  },
                  validator: (val) => val == null ? "Required" : null,
                ),
                SizedBox(height: 8,),
                DropdownSearch<String>(
                  items: gps.map((e) => e['name'].toString()).toList(),
                  selectedItem: selectedGP != null ? gps.firstWhere((e) => e['id'].toString() == selectedGP)['name'] : null,
                  dropdownDecoratorProps: const DropDownDecoratorProps(dropdownSearchDecoration: InputDecoration(labelText: "Gram Panchayat",border: OutlineInputBorder())),
                  onChanged: (val) {
                    final gp = gps.firstWhere((e) => e['name'] == val);
                    setState(() {
                      selectedGP = gp['id'].toString();
                      selectedBooth = null;
                      booths = [];
                    });
                    fetchBooths(gp['id'].toString());
                  },
                  validator: (val) => val == null ? "Required" : null,
                ),
                SizedBox(height: 8,),
                DropdownSearch<String>(
                  items: booths.map((e) => e['name'].toString()).toList(),
                  selectedItem: selectedBooth != null ? booths.firstWhere((e) => e['id'].toString() == selectedBooth)['name'] : null,
                  dropdownDecoratorProps: const DropDownDecoratorProps(dropdownSearchDecoration: InputDecoration(labelText: "Booth",border: OutlineInputBorder())),
                  onChanged: (val) {
                    final booth = booths.firstWhere((e) => e['name'] == val);
                    setState(() => selectedBooth = booth['id'].toString());
                  },
                  validator: (val) => val == null ? "Required" : null,
                ),
                SizedBox(height: 8,),
                TextFormField(controller: headName, decoration: const InputDecoration(labelText: "Head Beneficiary Name", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Required" : null),
                SizedBox(height: 8,),
                TextFormField(controller: mobile, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: "Mobile No", border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Required" : null),
                SizedBox(height: 8,),
                TextFormField(controller: aadhaar, decoration: const InputDecoration(labelText: "Aadhaar No",border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Required" : null),
                SizedBox(height: 8,),
                TextFormField(controller: voter, decoration: const InputDecoration(labelText: "Voter No",border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Required" : null),
                SizedBox(height: 8,),
                TextFormField(controller: guardian, decoration: const InputDecoration(labelText: "S/O, W/O, D/O",border: OutlineInputBorder()), validator: (v) => v!.isEmpty ? "Required" : null),
                const SizedBox(height: 10),
                ElevatedButton.icon(onPressed: openFamilyDialog, icon: const Icon(Icons.group), label: const Text("Add Family Member")),
                ...familyMembers.map((m) => ListTile(title: Text("${m['name']} (${m['relation']})"))).toList(),
                const Divider(),
                const Text("Awas Plus"),
                Column(
                  children: ['Yes', 'No', 'Not Eligible'].map((opt) => RadioListTile<String>(
                    title: Text(opt),
                    value: opt,
                    groupValue: awasStatus,
                    onChanged: (val) => setState(() => awasStatus = val),
                  )).toList(),
                ),
                schemeField("Laxmi Bhandar", laxmi),
                SizedBox(height: 8,),
                schemeField("Khadyasathi", khadyasathi),
                SizedBox(height: 8,),
                schemeField("Saraswati", saraswati),
                SizedBox(height: 8,),
                schemeField("Bidhababhata", bidhaba),
                SizedBox(height: 8,),
                schemeField("Bardhakkovata", bardhakko),
                SizedBox(height: 8,),
                TextFormField(controller: remarks, decoration: const InputDecoration(labelText: "Remarks"), maxLines: 3),
                const SizedBox(height: 10),
                if (selectedImage != null) Image.file(selectedImage!, height: 150),
                ElevatedButton.icon(onPressed: pickImage, icon: const Icon(Icons.camera_alt), label: const Text("Capture Photo")),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: submitForm,
                  icon: const Icon(Icons.send),
                  label: const Text("Submit"),
                  style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
                ),
              ],
            ),
          ),
          if (isSubmitting)
            Container(
              color: Colors.black45,
              child:  Center(child: Lottie.asset(
                    'assets/animation/load.json',
                    width: 200,
                    height: 200,
                    repeat: true,
                  ),),
            ),
        ],
      ),
    );
  }
}
