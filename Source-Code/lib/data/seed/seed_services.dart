import 'package:material_ui/material_ui.dart';

import '../models/government_service.dart';
import '../models/service_category.dart';

class SeedServices {
  SeedServices._();

  static const List<ServiceCategory> categories = [
    ServiceCategory(
      id: 'education',
      title: 'Education',
      description: 'Scholarships, student loans, free books, and study grants.',
      icon: Icons.school_rounded,
      accentColor: Color(0xFF1565C0), // Civic Royal Blue
    ),
    ServiceCategory(
      id: 'agriculture',
      title: 'Agriculture',
      description: 'Crop insurance, farmer income support, and seed subsidies.',
      icon: Icons.agriculture_rounded,
      accentColor: Color(0xFF00796B), // Civic Teal
    ),
    ServiceCategory(
      id: 'healthcare',
      title: 'Healthcare',
      description: 'Health insurance cards, hospital aid, and family checkups.',
      icon: Icons.health_and_safety_rounded,
      accentColor: Color(0xFF0288D1), // Ocean Blue
    ),
    ServiceCategory(
      id: 'employment',
      title: 'Employment',
      description: 'Job portals, skill training, and youth apprenticeships.',
      icon: Icons.work_rounded,
      accentColor: Color(0xFF283593), // Deep Indigo
    ),
    ServiceCategory(
      id: 'women-empowerment',
      title: 'Women Empowerment',
      description: 'Self-help grants, maternity care, and safety support.',
      icon: Icons.diversity_1_rounded,
      accentColor: Color(0xFF3949AB), // Indigo Blue
    ),
    ServiceCategory(
      id: 'housing',
      title: 'Housing',
      description: 'Affordable homes, rent help, and home repair subsidies.',
      icon: Icons.home_work_rounded,
      accentColor: Color(0xFF1976D2), // Cobalt Blue
    ),
    ServiceCategory(
      id: 'financial-assistance',
      title: 'Financial Assistance',
      description: 'Pensions, direct cash aid, and low-interest support loans.',
      icon: Icons.account_balance_wallet_rounded,
      accentColor: Color(0xFF0D47A1), // Deep Navy Blue
    ),
    ServiceCategory(
      id: 'civic-services',
      title: 'Civic & ID Services',
      description: 'Passports, driver licenses, certificates, and business IDs.',
      icon: Icons.badge_rounded,
      accentColor: Color(0xFF2C5F8A), // Steel Blue
    ),
  ];

  static const List<GovernmentService> services = [
    GovernmentService(
      id: 'student-scholarship',
      categoryId: 'education',
      title: 'Student Scholarship Scheme',
      shortSummary:
          'Financial aid for tuition, books, and living costs for eligible students.',
      department: 'Department of Education & Student Welfare',
      estimatedTimeline: '15 – 30 working days',
      estimatedFee: 'No application fee',
      mode: 'Online',
      officialPortalUrl: 'https://www.usa.gov/financial-aid',
      isPopular: true,
      requiredDocuments: [
        RequiredDocument(
          id: 'edu-id',
          name: 'Student Identity Card',
          details: 'Valid school, college, or university enrollment proof.',
        ),
        RequiredDocument(
          id: 'edu-marks',
          name: 'Previous Academic Mark Sheet',
          details: 'Official grade report or transcript from the last term.',
        ),
        RequiredDocument(
          id: 'edu-income',
          name: 'Family Income Certificate',
          details: 'Issued by the local revenue office or recent tax statement.',
        ),
        RequiredDocument(
          id: 'edu-bank',
          name: 'Bank Account Details',
          details: 'Active student or guardian bank passbook copy for transfer.',
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Check scholarship eligibility',
          description:
              'Confirm course level, minimum marks, and annual family income limits on the official portal.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Fill the scholarship form online',
          description:
              'Enter your school details, academic scores, and bank account number accurately.',
          estimatedTime: '20 mins',
          tip: 'Double-check your bank account number so payouts are not delayed.',
        ),
        ProcedureStep(
          order: 3,
          title: 'Upload clear document scans',
          description:
              'Attach readable PDFs or photos of your ID, mark sheet, and income certificate.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 4,
          title: 'Complete institute verification',
          description:
              'Share your submitted application ID with your school or college office for approval.',
          estimatedTime: '15 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'farmer-crop-insurance',
      categoryId: 'agriculture',
      title: 'Farmer Support & Crop Insurance',
      shortSummary:
          'Income assistance and protection against weather damage for farmers.',
      department: 'Department of Agriculture & Rural Development',
      estimatedTimeline: '10 – 20 working days',
      estimatedFee: 'Subsidized low premium',
      mode: 'Online + Local Center',
      officialPortalUrl: 'https://www.usa.gov/disaster-food-help',
      isPopular: true,
      requiredDocuments: [
        RequiredDocument(
          id: 'agri-id',
          name: 'Farmer Photo ID',
          details: 'National ID or government-issued identity card.',
        ),
        RequiredDocument(
          id: 'agri-land',
          name: 'Land Ownership or Lease Record',
          details: 'Recent land extract, title copy, or tenancy agreement.',
        ),
        RequiredDocument(
          id: 'agri-bank',
          name: 'Bank Passbook Copy',
          details: 'Linked account where subsidy or claim money is sent.',
        ),
        RequiredDocument(
          id: 'agri-crop',
          name: 'Sowing / Crop Certificate',
          details: 'Optional confirmation of the crop planted this season.',
          isMandatory: false,
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Verify land and crop details',
          description:
              'Check your plot area, location, and seasonal crop category before starting the form.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Submit enrollment online or at a kiosk',
          description:
              'Apply on the agriculture portal or visit your nearest village service center for help.',
          estimatedTime: '15 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Save your policy receipt',
          description:
              'Keep the printed confirmation slip safe in case you need to report crop loss later.',
          estimatedTime: '5 mins',
          tip: 'Report weather or pest damage within 72 hours using your receipt number.',
        ),
      ],
    ),
    GovernmentService(
      id: 'health-card',
      categoryId: 'healthcare',
      title: 'Public Health Benefit Enrollment',
      shortSummary:
          'Check eligibility, prepare income documents, and enroll cleanly.',
      department: 'Public Health & Welfare Agency',
      estimatedTimeline: '10 – 21 working days',
      estimatedFee: 'No application fee',
      mode: 'Online',
      officialPortalUrl: 'https://www.usa.gov/health-insurance',
      isPopular: true,
      requiredDocuments: [
        RequiredDocument(
          id: 'hc-id',
          name: 'Household Identity Proofs',
          details: 'ID cards or birth records for all household applicants.',
        ),
        RequiredDocument(
          id: 'hc-income',
          name: 'Recent Income Proof',
          details: 'Pay stubs, tax return, or benefit award letter.',
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Verify household eligibility',
          description:
              'Use the official eligibility checker with your household size and income estimate.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Upload supporting documents',
          description:
              'Submit clear, readable photos or PDFs of identity and income records.',
          estimatedTime: '15 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Track approval and receive card',
          description:
              'Monitor your portal inbox for any follow-up requests until enrollment is confirmed.',
          estimatedTime: '5 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'skill-job-training',
      categoryId: 'employment',
      title: 'Job & Skill Training Program',
      shortSummary:
          'Free career training, youth apprenticeships, and job placement support.',
      department: 'Ministry of Labor & Skill Development',
      estimatedTimeline: '7 – 14 working days',
      estimatedFee: 'Free for eligible applicants',
      mode: 'Online + Training Center',
      officialPortalUrl: 'https://www.usa.gov/job-search',
      requiredDocuments: [
        RequiredDocument(
          id: 'emp-id',
          name: 'Government Photo ID',
          details: 'National ID, passport, or driver license.',
        ),
        RequiredDocument(
          id: 'emp-edu',
          name: 'Highest Education Certificate',
          details: 'School diploma, degree, or vocational certificate.',
        ),
        RequiredDocument(
          id: 'emp-photo',
          name: 'Recent Passport Photo',
          details: 'Clear digital photograph for your training profile.',
          isMandatory: false,
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Register as a job seeker',
          description:
              'Create a profile on the official employment portal with your phone number and skills.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Choose a training course or apprenticeship',
          description:
              'Pick a nearby center offering courses that match your career goals.',
          estimatedTime: '15 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Attend orientation and start learning',
          description:
              'Bring your original ID on the first day to confirm your seat.',
          estimatedTime: '30 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'women-support-grant',
      categoryId: 'women-empowerment',
      title: 'Women Entrepreneurship & Support Grant',
      shortSummary:
          'Funding, mentorship, and small-business training designed for women.',
      department: 'Department of Women & Child Development',
      estimatedTimeline: '14 – 28 working days',
      estimatedFee: 'No application fee',
      mode: 'Online + Local Center',
      officialPortalUrl: 'https://www.usa.gov/small-business',
      requiredDocuments: [
        RequiredDocument(
          id: 'wm-id',
          name: 'Applicant Photo ID & Address Proof',
          details: 'Valid government ID showing current residential address.',
        ),
        RequiredDocument(
          id: 'wm-bank',
          name: 'Personal Bank Account Proof',
          details: 'Cancelled cheque or passbook copy in the applicant’s name.',
        ),
        RequiredDocument(
          id: 'wm-plan',
          name: 'Simple Business or Project Note',
          details: 'One-page summary of your idea, service, or group goal.',
          isMandatory: false,
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Select the right grant program',
          description:
              'Compare individual entrepreneur grants and self-help group support schemes.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Submit the online application form',
          description:
              'Fill in your contact details, bank info, and brief activity summary.',
          estimatedTime: '20 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Complete verification & counseling',
          description:
              'Attend a short briefing at your district welfare office to finalize approval.',
          estimatedTime: '45 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'affordable-housing-subsidy',
      categoryId: 'housing',
      title: 'Affordable Housing Subsidy Scheme',
      shortSummary:
          'Interest subsidies and grants to help families buy or repair a home.',
      department: 'Department of Housing & Urban Affairs',
      estimatedTimeline: '20 – 45 working days',
      estimatedFee: 'No official portal fee',
      mode: 'Online + Bank Branch',
      officialPortalUrl: 'https://www.usa.gov/housing-help',
      requiredDocuments: [
        RequiredDocument(
          id: 'hs-id',
          name: 'Household Identity Proofs',
          details: 'Photo IDs for the primary applicant and co-applicant.',
        ),
        RequiredDocument(
          id: 'hs-income',
          name: 'Annual Income Proof',
          details: 'Salary slips, tax return, or self-declaration certificate.',
        ),
        RequiredDocument(
          id: 'hs-property',
          name: 'Property / Rental Papers',
          details: 'House deed, allotment letter, or current lease copy.',
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Confirm family income category',
          description:
              'Check which subsidy tier applies to your total annual household income.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Apply online or via partner bank',
          description:
              'Submit your housing form with identity, income, and property documents.',
          estimatedTime: '25 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Track verification and disbursement',
          description:
              'Keep your application reference number to monitor inspection and payout status.',
          estimatedTime: '5 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'senior-pension-aid',
      categoryId: 'financial-assistance',
      title: 'Senior Citizen Pension & Direct Aid',
      shortSummary:
          'Monthly financial assistance delivered directly to eligible seniors’ bank accounts.',
      department: 'Social Welfare & Treasury Department',
      estimatedTimeline: '15 – 30 working days',
      estimatedFee: 'Free service',
      mode: 'Online + Local Center',
      officialPortalUrl: 'https://www.usa.gov/benefits',
      requiredDocuments: [
        RequiredDocument(
          id: 'fin-age',
          name: 'Age Proof Document',
          details: 'Birth certificate, passport, or senior citizen ID card.',
        ),
        RequiredDocument(
          id: 'fin-id',
          name: 'Identity & Address Proof',
          details: 'National ID card or recent utility bill.',
        ),
        RequiredDocument(
          id: 'fin-bank',
          name: 'Active Bank Passbook Copy',
          details: 'For receiving monthly direct benefit transfers safely.',
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Check age and income eligibility',
          description:
              'Verify the minimum age requirement and annual income limit on the welfare portal.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Submit pension enrollment form',
          description:
              'Apply online with a family member’s help or visit your local citizen service desk.',
          estimatedTime: '15 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Receive approval & first transfer',
          description:
              'Once verified, monthly payments begin directly into your linked bank account.',
          estimatedTime: '5 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'passport-renewal',
      categoryId: 'civic-services',
      title: 'Passport Renewal',
      shortSummary:
          'Step-by-step guide to renew an expiring or full citizen passport.',
      department: 'Department of Passports & Immigration',
      estimatedTimeline: '7 – 15 working days',
      estimatedFee: 'Varies by processing tier',
      mode: 'Online + In-person',
      officialPortalUrl: 'https://www.usa.gov/renew-adult-passport',
      requiredDocuments: [
        RequiredDocument(
          id: 'doc-old-passport',
          name: 'Current or Expired Passport',
          details: 'Original booklet plus a photocopy of the bio-data pages.',
        ),
        RequiredDocument(
          id: 'doc-id-proof',
          name: 'Government Photo ID',
          details: 'Valid national ID card or driver license.',
        ),
        RequiredDocument(
          id: 'doc-photo',
          name: 'Recent Passport Photographs',
          details: 'Two color photos on a plain light background.',
        ),
        RequiredDocument(
          id: 'doc-address',
          name: 'Proof of Current Address',
          details: 'Utility bill, bank statement, or lease agreement.',
          isMandatory: false,
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Create or sign in on the portal',
          description:
              'Register on the official passport portal using a verified email address and phone number.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Complete the renewal application',
          description:
              'Double-check name spelling, date of birth, and address exactly as printed on supporting documents.',
          estimatedTime: '15 mins',
          tip: 'Save a PDF copy of your submitted form and confirmation number.',
        ),
        ProcedureStep(
          order: 3,
          title: 'Pay the fee and book an appointment',
          description:
              'Complete the online payment and choose an appointment slot at your nearest passport office.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 4,
          title: 'Attend verification and biometrics',
          description:
              'Bring original documents and your printed appointment receipt on the scheduled date.',
          estimatedTime: '45 – 60 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'drivers-license-new',
      categoryId: 'civic-services',
      title: 'Driver License Application',
      shortSummary:
          'Complete checklist from learner permit to permanent driving license.',
      department: 'Department of Motor Vehicles',
      estimatedTimeline: '14 – 30 working days',
      estimatedFee: 'Varies by vehicle class',
      mode: 'Online + In-person',
      officialPortalUrl: 'https://www.usa.gov/drivers-license',
      requiredDocuments: [
        RequiredDocument(
          id: 'dl-identity',
          name: 'Identity & Age Proof',
          details: 'Passport, birth certificate, or national ID card.',
        ),
        RequiredDocument(
          id: 'dl-residence',
          name: 'Proof of Residence',
          details: 'Recent utility bill, rental contract, or bank statement.',
        ),
        RequiredDocument(
          id: 'dl-medical',
          name: 'Vision / Medical Certificate',
          details: 'Required if specified for your age group or license class.',
          isMandatory: false,
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Submit learner permit application',
          description:
              'Fill out the official form online and upload digital scans of your identity and address proofs.',
          estimatedTime: '15 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Pass the road-rules knowledge test',
          description:
              'Review traffic signs and safety laws before attending your theory test appointment.',
          estimatedTime: '30 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Complete supervised driving practice',
          description:
              'Fulfill the required practice period while holding a valid learner permit.',
          estimatedTime: '30 days (typical)',
        ),
        ProcedureStep(
          order: 4,
          title: 'Pass the practical driving test',
          description:
              'Attend the road test with a roadworthy vehicle and valid insurance documents.',
          estimatedTime: '45 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'birth-certificate',
      categoryId: 'civic-services',
      title: 'Birth Certificate Request',
      shortSummary:
          'How to apply for an official certified copy of a birth record.',
      department: 'Civil Registration Office',
      estimatedTimeline: '5 – 10 working days',
      estimatedFee: 'Standard copy fee applies',
      mode: 'Online',
      officialPortalUrl: 'https://www.usa.gov/birth-certificate',
      requiredDocuments: [
        RequiredDocument(
          id: 'bc-id',
          name: 'Applicant Photo ID',
          details: 'Valid ID proving eligibility to request the record.',
        ),
        RequiredDocument(
          id: 'bc-details',
          name: 'Birth Record Details',
          details: 'Full name at birth, date, place of birth, and parents’ names.',
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Locate the issuing civil office',
          description:
              'Confirm the municipality or state registry where the birth was originally recorded.',
          estimatedTime: '5 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Fill the certified-copy request',
          description:
              'Provide accurate birth details and indicate the number of certified copies needed.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Verify identity and pay the fee',
          description:
              'Upload a clear ID scan and submit the processing fee through the official portal.',
          estimatedTime: '5 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'address-change',
      categoryId: 'civic-services',
      title: 'Official Address Update',
      shortSummary:
          'Update your residential address across ID, mail, and civic records.',
      department: 'Civic Records & Postal Services',
      estimatedTimeline: '3 – 7 working days',
      estimatedFee: 'Often free online',
      mode: 'Online',
      officialPortalUrl: 'https://www.usa.gov/change-address',
      requiredDocuments: [
        RequiredDocument(
          id: 'addr-id',
          name: 'Valid Photo ID',
          details: 'National ID, passport, or driver license.',
        ),
        RequiredDocument(
          id: 'addr-proof',
          name: 'New Address Proof',
          details: 'Signed lease, property deed, or recent utility statement.',
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Prepare proof of your new address',
          description:
              'Ensure the document shows your full name and the complete new street address.',
          estimatedTime: '5 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Submit the online change request',
          description:
              'Update postal forwarding first, then submit updates to ID and tax agencies.',
          estimatedTime: '10 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Confirm receipt of updated record',
          description:
              'Save confirmation emails and check your mailbox for updated cards or notices.',
          estimatedTime: '5 mins',
        ),
      ],
    ),
    GovernmentService(
      id: 'small-business-reg',
      categoryId: 'civic-services',
      title: 'Small Business Registration',
      shortSummary:
          'Register a business name, obtain a tax ID, and review local permits.',
      department: 'Department of Commerce & Revenue',
      estimatedTimeline: '5 – 14 working days',
      estimatedFee: 'Varies by entity & region',
      mode: 'Online',
      officialPortalUrl: 'https://www.usa.gov/start-business',
      requiredDocuments: [
        RequiredDocument(
          id: 'biz-id',
          name: 'Owner Identity Verification',
          details: 'Government-issued photo ID of all founders or owners.',
        ),
        RequiredDocument(
          id: 'biz-address',
          name: 'Registered Business Address',
          details: 'Physical address where official notices can be delivered.',
        ),
        RequiredDocument(
          id: 'biz-name',
          name: 'Proposed Business Name Options',
          details: 'Prepare 2–3 unique names in case your first choice is taken.',
          isMandatory: false,
        ),
      ],
      steps: [
        ProcedureStep(
          order: 1,
          title: 'Choose legal structure and name',
          description:
              'Decide between sole proprietorship, partnership, or incorporated entity.',
          estimatedTime: '20 mins',
        ),
        ProcedureStep(
          order: 2,
          title: 'Register with the business registry',
          description:
              'File formation paperwork and confirm your business name availability.',
          estimatedTime: '20 mins',
        ),
        ProcedureStep(
          order: 3,
          title: 'Apply for tax ID and local licenses',
          description:
              'Obtain your tax identification number and verify municipal operating permits.',
          estimatedTime: '15 mins',
        ),
      ],
    ),
  ];
}
