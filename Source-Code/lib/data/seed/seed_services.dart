import 'package:material_ui/material_ui.dart';

import '../models/government_service.dart';
import '../models/service_category.dart';

class SeedServices {
  SeedServices._();

  static const List<ServiceCategory> categories = [
    ServiceCategory(
      id: 'identity',
      title: 'Identity & IDs',
      description: 'Passports, national IDs, and address updates.',
      icon: Icons.badge_rounded,
      accentColor: Color(0xFF1565C0), // Civic Royal Blue
    ),
    ServiceCategory(
      id: 'transport',
      title: 'Driving & Travel',
      description: 'Driver licenses, vehicle registration, and permits.',
      icon: Icons.directions_car_rounded,
      accentColor: Color(0xFF0277BD), // Ocean Blue
    ),
    ServiceCategory(
      id: 'certificates',
      title: 'Certificates',
      description: 'Birth, marriage, residence, and income certificates.',
      icon: Icons.description_rounded,
      accentColor: Color(0xFF3949AB), // Indigo Blue
    ),
    ServiceCategory(
      id: 'welfare',
      title: 'Health & Benefits',
      description: 'Healthcare cards, pensions, and citizen support.',
      icon: Icons.health_and_safety_rounded,
      accentColor: Color(0xFF00838F), // Calm Teal Blue
    ),
    ServiceCategory(
      id: 'business',
      title: 'Business & Tax',
      description: 'Trade licenses, tax registration, and filings.',
      icon: Icons.business_center_rounded,
      accentColor: Color(0xFF28558A), // Deep Steel Blue
    ),
  ];

  static const List<GovernmentService> services = [
    GovernmentService(
      id: 'passport-renewal',
      categoryId: 'identity',
      title: 'Passport Renewal',
      shortSummary:
          'Step-by-step guide to renew an expiring or full citizen passport.',
      department: 'Department of Passports & Immigration',
      estimatedTimeline: '7 – 15 working days',
      estimatedFee: 'Varies by processing tier',
      mode: 'Online + In-person',
      officialPortalUrl: 'https://www.usa.gov/renew-adult-passport',
      isPopular: true,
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
      categoryId: 'transport',
      title: 'Driver License Application',
      shortSummary:
          'Complete checklist from learner permit to permanent driving license.',
      department: 'Department of Motor Vehicles',
      estimatedTimeline: '14 – 30 working days',
      estimatedFee: 'Varies by vehicle class',
      mode: 'Online + In-person',
      officialPortalUrl: 'https://www.usa.gov/drivers-license',
      isPopular: true,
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
      categoryId: 'certificates',
      title: 'Birth Certificate Request',
      shortSummary:
          'How to apply for an official certified copy of a birth record.',
      department: 'Civil Registration Office',
      estimatedTimeline: '5 – 10 working days',
      estimatedFee: 'Standard copy fee applies',
      mode: 'Online',
      officialPortalUrl: 'https://www.usa.gov/birth-certificate',
      isPopular: true,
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
      categoryId: 'identity',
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
      id: 'health-card',
      categoryId: 'welfare',
      title: 'Public Health Benefit Enrollment',
      shortSummary:
          'Check eligibility, prepare income documents, and enroll cleanly.',
      department: 'Public Health & Welfare Agency',
      estimatedTimeline: '10 – 21 working days',
      estimatedFee: 'No application fee',
      mode: 'Online',
      officialPortalUrl: 'https://www.usa.gov/health-insurance',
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
      id: 'small-business-reg',
      categoryId: 'business',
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
