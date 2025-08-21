import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('개인정보 처리방침'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '개인정보 처리방침',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(context, '1. 개인정보의 처리 목적'),
            _buildSectionContent(
              context,
              'LP Zip(이하 "회사")은 다음의 목적을 위하여 개인정보를 처리합니다. 처리하고 있는 개인정보는 다음의 목적 이외의 용도로는 이용되지 않으며, 이용 목적이 변경되는 경우에는 개인정보 보호법 제18조에 따라 별도의 동의를 받는 등 필요한 조치를 이행할 예정입니다.\n\n가. 서비스 제공\n콘텐츠 제공, 맞춤 서비스 제공 등 서비스 제공과 관련한 목적으로 개인정보를 처리합니다.\n\n나. 회원 관리\n회원제 서비스 이용에 따른 본인 식별, 불량 회원의 부정 이용 방지와 비인가 사용 방지, 가입 의사 확인, 분쟁 조정을 위한 기록 보존 등을 목적으로 개인정보를 처리합니다.',
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(context, '2. 개인정보의 처리 및 보유 기간'),
            _buildSectionContent(
              context,
              '회사는 법령에 따른 개인정보 보유·이용기간 또는 정보주체로부터 개인정보를 수집 시에 동의받은 개인정보 보유·이용기간 내에서 개인정보를 처리·보유합니다. 각각의 개인정보 처리 및 보유 기간은 다음과 같습니다.\n\n- 회원 가입 및 관리 : 서비스 공급완료 및 요금결제·정산 완료시까지. 다만, 다음의 사유에 해당하는 경우에는 해당 기간 종료시까지.\n1) 관계 법령 위반에 따른 수사·조사 등이 진행중인 경우에는 해당 수사·조사 종료시까지\n2) 홈페이지 이용에 따른 채권·채무관계 잔존시에는 해당 채권·채무관계 정산시까지',
            ),
             const SizedBox(height: 24),
            _buildSectionTitle(context, '3. 정보주체의 권리·의무 및 행사방법'),
            _buildSectionContent(
              context,
              '정보주체는 회사에 대해 언제든지 다음 각 호의 개인정보 보호 관련 권리를 행사할 수 있습니다.\n1. 개인정보 열람요구\n2. 오류 등이 있을 경우 정정 요구\n3. 삭제요구\n4. 처리정지 요구',
            ),
             const SizedBox(height: 24),
            _buildSectionTitle(context, '4. 개인정보의 제3자 제공'),
            _buildSectionContent(
              context,
              '회사는 정보주체의 개인정보를 제1조(개인정보의 처리 목적)에서 명시한 범위 내에서만 처리하며, 정보주체의 동의, 법률의 특별한 규정 등 개인정보 보호법 제17조에 해당하는 경우에만 개인정보를 제3자에게 제공합니다. 회사는 원칙적으로 이용자의 개인정보를 외부에 제공하지 않습니다.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  Widget _buildSectionContent(BuildContext context, String content) {
    return Text(
      content,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
    );
  }
} 