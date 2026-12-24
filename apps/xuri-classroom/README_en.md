## Introduction

**Xuri Classroom** is an open-source, self-hosted online exam, question bank, practice, survey, and learning analytics platform designed for vocational schools, training centers, and enterprise assessments. All data stays on your own server.

## Default Credentials

- Default Username: `admin`
- Default Password: `123456`
- **Security Notice**: Change the default administrator password immediately after your first login.

## Key Features

- **Exams & Paper Assembly**: Visual drag-and-drop designer supporting 20 question types, question-bank assembly, server-enforced time windows, tab-switch proctoring, shuffling, and multi-attempt score history.
- **Question Bank & AI Assistant**: Batch Excel & Word import (with inline images), plus built-in AI assistant and native MCP support for smart import, question bank QA, paper assembly, batch subjective grading, and mistake drills.
- **Practice & Mistake Notebook**: Instant-feedback practice mode with resume support and automatic mistake tracking.
- **Analytics & Batch Export**: Multi-dimensional filtering and batch export to Excel, Score Sheet PDF, Answer Sheet PDF, Long PNG, and Sign-off Roster.
- **Security & RBAC**: Fine-grained `Permission → Role → Group / User` access control, dynamic user watermarks, copy protection, export passwords, and audit logs.

## Notes

1. This package bundles a dedicated MySQL 26.10 container with automatic first-boot schema initialization (`init-mysql.sql`).
2. Upgrading an existing installation reuses its MySQL data directory and lets MySQL 26.10 perform the upgrade. Back up the application and database data first. MySQL does not support a direct downgrade from 26.10 to 9.7; rollback requires restoring the pre-upgrade backup. See [Before You Begin](https://dev.mysql.com/doc/refman/26.10/en/upgrade-before-you-begin.html).
3. `JWT_SECRET` must be at least 32 bytes (256 bits). If an older installation uses a shorter value, set a new sufficiently long secret in the app parameters before starting; changing it invalidates existing sessions.
4. Initial startup takes about 30–60 seconds for MySQL initialization and Spring Boot boot-up.
5. Licensed under AGPL-3.0. Full documentation: [https://hermannmayer.github.io/xuri-classroom/](https://hermannmayer.github.io/xuri-classroom/).
