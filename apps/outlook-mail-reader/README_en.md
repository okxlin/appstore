# Outlook Mail Reader

## Introduction

Manage Outlook and other IMAP mailboxes, read messages and maintain account authorization.

## Features

- Mailbox grouping and message reading
- Authorization refresh strategies and task records
- Message sharing, account import/export and temporary mailboxes

## Usage

Sign in with the installation password, then add your mailbox credentials. The login password seeds the database only on first initialization; change it in the interface afterward. Retain the encryption key and back it up with data, which also contains the database and skins. Mail retrieval, authorization refresh and third-party temporary mailboxes require valid accounts, service credentials and connectivity. This package follows the official single-service Docker deployment and uses 1Panel for image updates; in-app Docker updates are disabled. The upstream README declares the MIT license; see the source links below.

## Links

- [Website](https://github.com/assast/outlookEmail)
- [Documentation](https://github.com/assast/outlookEmail/blob/a1dddc722e8f7c967846984fa680b69f3e19e09e/docs/deployment.md)
- [Source](https://github.com/assast/outlookEmail)

The upstream image still contains High severity dependency vulnerabilities. Restrict the management port to trusted networks and keep the image updated through 1Panel.
