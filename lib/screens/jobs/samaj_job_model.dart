import 'package:flutter/material.dart';

/// Data model for a community Job listing
class SamajJob {
  final String id;
  final String title;
  final String company;
  final String jobType; // Full-Time, Part-Time, Internship, Contract
  final String location;
  final String experience;
  final String salary;
  final String description;
  final String postedAgo;
  final String category;
  final IconData icon;
  final List<String> responsibilities;
  final List<String> requirements;
  final List<String> skills;
  final String aboutCompany;
  final String contactEmail;
  final String contactPhone;
  final String contactPerson;
  final String? recruiterAvatar;

  const SamajJob({
    required this.id,
    required this.title,
    required this.company,
    required this.jobType,
    required this.location,
    required this.experience,
    required this.salary,
    required this.description,
    required this.postedAgo,
    required this.category,
    required this.icon,
    required this.responsibilities,
    required this.requirements,
    required this.skills,
    required this.aboutCompany,
    required this.contactEmail,
    required this.contactPhone,
    required this.contactPerson,
    this.recruiterAvatar,
  });
}
