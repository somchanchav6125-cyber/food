import 'package:flutter/material.dart';
import 'package:myhomework/view/fromHomepage/homepage_page1.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';

class SupportApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ស្នើសុំជំនួយ',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Khmer'),
      home: SupportRequestPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SupportRequestPage extends StatefulWidget {
  @override
  _SupportRequestPageState createState() => _SupportRequestPageState();
}

class _SupportRequestPageState extends State<SupportRequestPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  List<File> _attachedImages = [];
  final ImagePicker _picker = ImagePicker();

  String _selectedIssueType = 'technical';
  bool _isSubmitting = false;

  final List<Map<String, dynamic>> _issueTypes = [
    {'value': 'technical', 'label': 'បញ្ហាបច្ចេកទេស'},
    {'value': 'billing', 'label': 'បញ្ហាទាក់ទងនឹងការទូទាត់'},
    {'value': 'account', 'label': 'បញ្ហាគណនី'},
    {'value': 'feature', 'label': 'ស្នើសុំលក្ខណៈពិសេសថ្មី'},
    {'value': 'other', 'label': 'បញ្ហាផ្សេងទៀត'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomepageProduct(
                  isAdmin: false,
                  userEmail: '',
                  userName: '',
                ),
              ),
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color.fromARGB(255, 255, 255, 255), // 🎨 ដាក់ពណ៌នៅទីនេះ
          ),
        ),

        title: Text(
          'ស្នើសុំជំនួយ',
          style: GoogleFonts.notoSansKhmer(
            fontSize: 20,
            color: const Color.fromARGB(255, 255, 255, 255),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFFD70C6D),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderSection(),
              SizedBox(height: 20),
              _buildContactInfoSection(),
              SizedBox(height: 20),
              _buildIssueTypeSection(),
              SizedBox(height: 20),
              _buildDescriptionSection(),
              SizedBox(height: 20),
              _buildAttachmentSection(),
              SizedBox(height: 30),
              _buildSubmitButton(),
              SizedBox(height: 20),
              _buildContactMethodsSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue[50]!, Colors.lightBlue[50]!],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.help_outline_rounded, size: 50, color: Colors.pink[700]),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'តើអ្នកមានបញ្ហាអ្វី?',
                  style: GoogleFonts.notoSansKhmer(
                    fontSize: 18,
                    color: Color(0xFFD70C6D),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'សូមបំពេញទម្រង់ខាងក្រោម ហើយក្រុមជំនួយរបស់យើងនឹងទាក់ទងទៅអ្នកឆាប់ៗនេះ។',
                  style: GoogleFonts.notoSansKhmer(
                    fontSize: 14,
                    color: Color(0xFFD70C6D),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfoSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.contact_page, color: Colors.pink[700]),
                SizedBox(width: 8),
                Text(
                  'ព័ត៌មានទំនាក់ទំនង',
                  style: GoogleFonts.notoSansKhmer(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFD70C6D),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'ឈ្មោះពេញ',
                labelStyle: GoogleFonts.notoSansKhmer(),
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink[700]!),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              style: GoogleFonts.notoSansKhmer(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'សូមបញ្ចូលឈ្មោះរបស់អ្នក';
                }
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: 'លេខទូរស័ព្ទ',
                labelStyle: GoogleFonts.notoSansKhmer(),
                prefixIcon: Icon(Icons.phone_iphone_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink[700]!),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              style: GoogleFonts.notoSansKhmer(),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'សូមបញ្ចូលលេខទូរស័ព្ទរបស់អ្នក';
                }
                if (!RegExp(r'^[0-9+\-\s]{9,15}$').hasMatch(value)) {
                  return 'សូមបញ្ចូលលេខទូរស័ព្ទដែលត្រឹមត្រូវ';
                }
                return null;
              },
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'អ៊ីមែល',
                labelStyle: GoogleFonts.notoSansKhmer(),
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink[700]!),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              style: GoogleFonts.notoSansKhmer(),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'សូមបញ្ចូលអ៊ីមែលរបស់អ្នក';
                }
                if (!RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return 'សូមបញ្ចូលអ៊ីមែលដែលត្រឹមត្រូវ';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIssueTypeSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.category_outlined, color: Colors.pink[700]),
                SizedBox(width: 8),
                Text(
                  'ប្រភេទបញ្ហា',
                  style: GoogleFonts.notoSansKhmer(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedIssueType,
              items: _issueTypes.map((type) {
                return DropdownMenuItem<String>(
                  value: type['value'],
                  child: Text(
                    type['label'],
                    style: GoogleFonts.notoSansKhmer(color: Colors.black),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedIssueType = value!;
                });
              },
              decoration: InputDecoration(
                labelText: 'ជ្រើសរើសប្រភេទបញ្ហា',
                labelStyle: GoogleFonts.notoSansKhmer(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
              ),
              style: GoogleFonts.notoSansKhmer(),
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _subjectController,
              decoration: InputDecoration(
                labelText: 'ចំណងជើងបញ្ហា',
                labelStyle: GoogleFonts.notoSansKhmer(),
                prefixIcon: Icon(Icons.title_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink[700]!),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              style: GoogleFonts.notoSansKhmer(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'សូមបញ្ចូលចំណងជើងបញ្ហា';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.description_outlined, color: Colors.pink[700]),
                SizedBox(width: 8),
                Text(
                  'ពិពណ៌នាអំពីបញ្ហា',
                  style: GoogleFonts.notoSansKhmer(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'សូមរាយបញ្ជីព័ត៌មានលម្អិតអំពីបញ្ហាដែលអ្នកកំពុងជួបប្រទះ រួមទាំងជំហានការដែលបណ្តាលឱ្យមានបញ្ហា។',
              style: GoogleFonts.notoSansKhmer(
                fontSize: 14,
                color: const Color.fromARGB(255, 40, 40, 40),
              ),
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              maxLines: 6,
              decoration: InputDecoration(
                hintText:
                    'ឧទាហរណ៍: ខ្ញុំមិនអាចចូលក្នុងគណនីរបស់ខ្ញុំបានទេ បន្ទាប់ពីខ្ញុំបានផ្លាស់ប្តូរពាក្យសម្ងាត់...',
                hintStyle: GoogleFonts.notoSansKhmer(
                  color: const Color.fromARGB(255, 57, 57, 57),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.pink[700]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignLabelWithHint: true,
              ),
              style: GoogleFonts.notoSansKhmer(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'សូមពិពណ៌នាអំពីបញ្ហារបស់អ្នក';
                }
                if (value.length < 15) {
                  return 'សូមផ្តល់ព័ត៌មានលម្អិតបន្ថែម (យ៉ាងហោចណាស់ ១៥ តួអក្សរ)';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.attach_file_outlined, color: Colors.pink[700]),
                SizedBox(width: 8),
                Text(
                  'ឯកសារភ្ជាប់',
                  style: GoogleFonts.notoSansKhmer(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              'អ្នកអាចភ្ជាប់រូបភាពដែលពាក់ព័ន្ធនឹងបញ្ហារបស់អ្នក (ជាជម្រើស)',
              style: GoogleFonts.notoSansKhmer(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 16),
            if (_attachedImages.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'រូបភាពដែលបានភ្ជាប់:',
                    style: GoogleFonts.notoSansKhmer(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _attachedImages.asMap().entries.map((entry) {
                      int index = entry.key;
                      File file = entry.value;
                      return Stack(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              image: DecorationImage(
                                image: FileImage(file),
                                fit: BoxFit.cover,
                              ),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _attachedImages.removeAt(index);
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _pickImage,
                    icon: Icon(Icons.add_photo_alternate_outlined),
                    label: Text(
                      'ភ្ជាប់រូបភាព',
                      style: GoogleFonts.notoSansKhmer(),
                    ),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Color(0xFFD70C6D),
                      backgroundColor: Colors.blue[50],
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                if (_attachedImages.isNotEmpty)
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _attachedImages.clear();
                      });
                    },
                    icon: Icon(Icons.delete_outline),
                    label: Text(
                      'លុបទាំងអស់',
                      style: GoogleFonts.notoSansKhmer(),
                    ),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.red[700],
                      backgroundColor: Colors.red[50],
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _isSubmitting ? null : _submitForm,
        child: _isSubmitting
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    'កំពុងដាក់ស្នើ...',
                    style: GoogleFonts.notoSansKhmer(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ],
              )
            : Text(
                'ដាក់ស្នើសំណើជំនួយ',
                style: GoogleFonts.notoSansKhmer(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Color(0xFFD70C6D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
      ),
    );
  }

  Widget _buildContactMethodsSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.contact_support_outlined, color: Colors.pink[700]),
                SizedBox(width: 8),
                Text(
                  'វិធីសាស្ត្រទាក់ទងផ្សេងទៀត',
                  style: GoogleFonts.notoSansKhmer(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(
              'ប្រសិនបើអ្នកចង់ទាក់ទងយើងខ្ញុំដោយផ្ទាល់ សូមប្រើវិធីសាស្ត្រទាក់ទងទាំងនេះ៖',
              style: GoogleFonts.notoSansKhmer(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 12),
            _buildContactMethodTile(
              icon: Icons.phone_in_talk_outlined,
              title: 'ទូរស័ព្ទ',
              subtitle: '0888319665',
              color: Colors.green,
              onTap: () => _launchPhone('0888319665'),
            ),
            _buildContactMethodTile(
              icon: Icons.email_outlined,
              title: 'អ៊ីមែល',
              subtitle: 'support@company.com',
              color: Colors.blue,
              onTap: () => _launchEmail('foodstore@gmail.com.com'),
            ),
            _buildContactMethodTile(
              icon: Icons.chat_outlined,
              title: 'Telegram',
              subtitle: '@company_support',
              color: Colors.lightBlue,
              onTap: () => _launchUrl('https://t.me/som_chanchav'),
            ),
            _buildContactMethodTile(
              icon: Icons.language_outlined,
              title: 'គេហទំព័រ',
              subtitle: 'www.company.com/support',
              color: Colors.purple,
              onTap: () => _launchUrl('https://www.company.com/foodStore'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactMethodTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: GoogleFonts.notoSansKhmer(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle, style: GoogleFonts.notoSansKhmer()),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
    );
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _attachedImages.add(File(image.path));
        });
        _showSnackBar('រូបភាពត្រូវបានបន្ថែមដោយជោគជ័យ');
      }
    } catch (e) {
      _showSnackBar('មិនអាចជ្រើសរូបភាពបាន: $e');
    }
  }

  Future<void> _launchPhone(String phone) async {
    final Uri url = Uri(scheme: 'tel', path: phone);
    if (await canLaunch(url.toString())) {
      await launch(url.toString());
    } else {
      _showSnackBar('មិនអាចបើកកម្មវិធីទូរស័ព្ទបាន');
    }
  }

  Future<void> _launchEmail(String email) async {
    final Uri url = Uri(scheme: 'mailto', path: email);
    if (await canLaunch(url.toString())) {
      await launch(url.toString());
    } else {
      _showSnackBar('មិនអាចបើកកម្មវិធីអ៊ីមែលបាន');
    }
  }

  Future<void> _launchUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      _showSnackBar('មិនអាចបើកតំណភ្ជាប់នេះបាន');
    }
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });

      await Future.delayed(Duration(seconds: 2));

      setState(() {
        _isSubmitting = false;
      });

      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'សំណើរបស់អ្នកត្រូវបានដាក់ស្នើ',
            style: GoogleFonts.notoSansKhmer(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: Text(
            'ក្រុមជំនួយរបស់យើងនឹងទាក់ទងទៅអ្នកតាមរយៈលេខទូរស័ព្ទ ឬអ៊ីមែលឆាប់ៗនេះ។ សូមអរគុណសម្រាប់ការទំនាក់ទំនងរបស់អ្នក។',
            style: GoogleFonts.notoSansKhmer(),
            textAlign: TextAlign.center,
          ),
          actions: [
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _clearForm();
                },
                child: Text('យល់ព្រម', style: GoogleFonts.notoSansKhmer()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFD70C6D),
                ),
              ),
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        );
      },
    );
  }

  void _clearForm() {
    _formKey.currentState!.reset();
    setState(() {
      _nameController.clear();
      _phoneController.clear();
      _emailController.clear();
      _subjectController.clear();
      _descriptionController.clear();
      _attachedImages.clear();
      _selectedIssueType = 'technical';
    });
    _showSnackBar('ទម្រង់ត្រូវបានសម្អាតរួចរាល់សម្រាប់ការប្រើប្រាស់បន្ត');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.notoSansKhmer()),
        duration: Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
