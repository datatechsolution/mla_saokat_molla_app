import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:sarasari_saokat/utils/api_service.dart';
import '../models/dropdown_models.dart';
import '../models/member_model.dart';

class Commiteedetailspage extends StatefulWidget {
  const Commiteedetailspage({super.key});

  @override
  State<Commiteedetailspage> createState() => _CommiteedetailspageState();
}

class _CommiteedetailspageState extends State<Commiteedetailspage> {
  String selectedLevel = 'bidhansabha';
  int? selectedBidhansabha;
  int? selectedBlock;
  int? selectedAnchal;
  int? selectedBooth;

  List<DropdownItem> bidhansabhas = [];
  List<DropdownItem> blocks = [];
  List<DropdownItem> anchals = [];
  List<DropdownItem> booths = [];

  List<CommitteeMember> members = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchBidhansabhas();
  }

  Future<void> fetchBidhansabhas() async {
    bidhansabhas = await ApiService.getDropdownList('bidhansabhas');
    setState(() {});
  }

  Future<void> fetchBlocks() async {
    if (selectedBidhansabha != null) {
      blocks = await ApiService.getDropdownList('blocks?bidhansabha=$selectedBidhansabha');
      setState(() {});
    }
  }

  Future<void> fetchAnchals() async {
    if (selectedBlock != null) {
      anchals = await ApiService.getDropdownList('anchals?block=$selectedBlock');
      setState(() {});
    }
  }

  Future<void> fetchBooths() async {
    if (selectedAnchal != null) {
      booths = await ApiService.getDropdownList('booths?anchal=$selectedAnchal');
      setState(() {});
    }
  }

  Future<void> fetchMembers() async {
    setState(() {
      isLoading = true;
      members.clear();
    });

    String url = 'members?';
    if (selectedLevel == 'bidhansabha' && selectedBidhansabha != null) {
      url += 'bidhansabha=$selectedBidhansabha';
    } else if (selectedLevel == 'block' && selectedBlock != null) {
      url += 'block=$selectedBlock';
    } else if (selectedLevel == 'anchal' && selectedAnchal != null) {
      url += 'anchal=$selectedAnchal';
    } else if (selectedLevel == 'booth' && selectedBooth != null) {
      url += 'booth=$selectedBooth';
    }

    members = await ApiService.getCommitteeMembers(url);
    setState(() => isLoading = false);
  }

  Widget buildDropdown({
    required String label,
    required int? value,
    required List<DropdownItem> items,
    required Function(int?) onChanged,
  }) {
    return DropdownButtonFormField<int>(
      decoration: InputDecoration(labelText: label, border: OutlineInputBorder()),
      value: value,
      items: items
          .map((e) => DropdownMenuItem<int>(
                value: e.id,
                child: Text(e.name),
              ))
          .toList(),
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Committee Members'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Committee Level', border: OutlineInputBorder()),
              value: selectedLevel,
              items: const [
                DropdownMenuItem(value: 'bidhansabha', child: Text('Bidhansabha')),
                DropdownMenuItem(value: 'block', child: Text('Block')),
                DropdownMenuItem(value: 'anchal', child: Text('Anchal')),
                DropdownMenuItem(value: 'booth', child: Text('Booth')),
              ],
              onChanged: (val) {
                setState(() {
                  selectedLevel = val!;
                  selectedBidhansabha = null;
                  selectedBlock = null;
                  selectedAnchal = null;
                  selectedBooth = null;
                  blocks.clear();
                  anchals.clear();
                  booths.clear();
                  members.clear();
                });
              },
            ),
            const SizedBox(height: 10),
            if (['bidhansabha', 'block', 'anchal', 'booth'].contains(selectedLevel))
              buildDropdown(
                label: 'Bidhansabha',
                value: selectedBidhansabha,
                items: bidhansabhas,
                onChanged: (val) {
                  selectedBidhansabha = val;
                  selectedBlock = null;
                  selectedAnchal = null;
                  selectedBooth = null;
                  fetchBlocks();
                },
              ),
            if (['block', 'anchal', 'booth'].contains(selectedLevel))
              buildDropdown(
                label: 'Block',
                value: selectedBlock,
                items: blocks,
                onChanged: (val) {
                  selectedBlock = val;
                  selectedAnchal = null;
                  selectedBooth = null;
                  fetchAnchals();
                },
              ),
            if (['anchal', 'booth'].contains(selectedLevel))
              buildDropdown(
                label: 'Anchal',
                value: selectedAnchal,
                items: anchals,
                onChanged: (val) {
                  selectedAnchal = val;
                  selectedBooth = null;
                  fetchBooths();
                },
              ),
            if (['booth'].contains(selectedLevel))
              buildDropdown(
                label: 'Booth',
                value: selectedBooth,
                items: booths,
                onChanged: (val) {
                  selectedBooth = val;
                },
              ),
            const SizedBox(height: 10),
            InkWell(
                          onTap: fetchMembers,
                          child: Container(
                            width: MediaQuery.of(context).size.width-50,
                            
                            padding: EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(14)
                            ),
                            child: Center(
                              child: Text("Get Members",textScaleFactor: 1.2, style: TextStyle(color: Colors.white),),
                            ),
                          ),
                        ),
            const SizedBox(height: 16),
            if (isLoading)
              Expanded(
                child: Center(
                  child: Lottie.asset(
                    'assets/animation/load.json',
                    width: 200,
                    height: 200,
                    repeat: true,
                  ),
                ),
              )
            else if (members.isEmpty)
              const Expanded(
                child: Center(child: Text('No members found.')),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: members.length,
                  itemBuilder: (context, index) {
                    final member = members[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      child: ListTile(
                        leading: member.imageUrl != null
                            ? Image.network(member.imageUrl!, width: 50, height: 50, fit: BoxFit.cover)
                            : const Icon(Icons.person),
                        title: Text(member.name ?? 'No Name'),
                        subtitle: Text(member.post ?? 'No Post'),
                        trailing: Text(member.phone ?? 'No Phone'),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
