class Project {
  final String title;
  final String subtitle;
  final String status;
  final Color statusColor;
  final double progress;

  Project({
    required this.title,
    required this.subtitle,
    required this.status,
    required this.statusColor,
    required this.progress,
  });
}

class Creator {
  final String name;
  final String artworks;
  final double rating;
  final String avatarColor;

  Creator({
    required this.name,
    required this.artworks,
    required this.rating,
    required this.avatarColor,
  });
}

class PerformanceData {
  final String year;
  final double pending;
  final double done;

  PerformanceData({
    required this.year,
    required this.pending,
    required this.done,
  });
}

import 'package:flutter/material.dart';

final List<Project> sampleProjects = [
  Project(
    title: 'Technology behind the Blockchain',
    subtitle: 'Project #1 • Separated details',
    status: 'In Progress',
    statusColor: Color(0xFF6C5CE7),
    progress: 0.65,
  ),
  Project(
    title: 'Technology behind the Blockchain',
    subtitle: 'Project #2 • Separated details',
    status: 'Pending',
    statusColor: Color(0xFFFDCB6E),
    progress: 0.35,
  ),
  Project(
    title: 'Technology behind the Blockchain',
    subtitle: 'Project #3 • Separated details',
    status: 'Done',
    statusColor: Color(0xFF00B894),
    progress: 1.0,
  ),
];

final List<Creator> sampleCreators = [
  Creator(name: 'greenblue_c8', artworks: '982', rating: 4.8, avatarColor: '#6C5CE7'),
  Creator(name: 'glow_e001', artworks: '745', rating: 4.6, avatarColor: '#E17055'),
  Creator(name: 'greenblue_c8', artworks: '610', rating: 4.5, avatarColor: '#00B894'),
  Creator(name: 'greenblue_c8', artworks: '520', rating: 4.3, avatarColor: '#FDCB6E'),
];

final List<PerformanceData> performanceData = [
  PerformanceData(year: '2015', pending: 20, done: 15),
  PerformanceData(year: '2016', pending: 35, done: 28),
  PerformanceData(year: '2017', pending: 28, done: 40),
  PerformanceData(year: '2018', pending: 45, done: 35),
  PerformanceData(year: '2019', pending: 38, done: 55),
  PerformanceData(year: '2020', pending: 60, done: 48),
];
