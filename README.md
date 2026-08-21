# KDE Service Menu PDF (Plasma 6)

A powerful and comprehensive KDE Plasma 6 Service Menu for advanced PDF operations directly from Dolphin or Konqueror.

![Version](https://img.shields.io/badge/version-2.5.2-blue)
![License](https://img.shields.io/badge/license-GPL--3-green)


> **⚠️ IMPORTANT NOTICE FOR PLASMA 6.7.x USERS**
> Due to an upstream bug in KDE Frameworks KIO (version 6.29) ([Bug 524239](https://bugs.kde.org/show_bug.cgi?id=524239)), using `X-KDE-Submenu` hides the entire service menu in Dolphin. 
> As a temporary workaround in version 2.5.2, submenus have been disabled and all actions are shown directly in the root context menu using legacy separators. This will be reverted back to a cleaner submenu structure once the KIO fix is distributed.
\n## 🌟 Features

### 📄 Extract from PDF
*   **Images**: Extract all images from the document.
*   **Text**: Convert PDF to plain text.
*   **Embedded files**: Extract attachments from PDF files.

### 🔄 Convert PDF to
*   **Optimization**: Compress PDF for screen, ebook, or print.
*   **Standards**: Convert to PDF/A-1b or PDF/A-2b.
*   **Formats**: Convert to DjVu, HTML, PNG, TIFF (FAX), or PostScript.

### 📖 Repaginate & Layout
*   **N-Up**: 2, 4, 6, or 8 pages per sheet (or custom).
*   **Booklet**: Create a printable booklet layout.

### 🛠️ Advanced Tools
*   **Merge**: Join selected PDF files in alphabetical order.
*   **Add**: Append a PDF document to another one.
*   **Rotate**: Left, right, overturn, or horizontal flip.
*   **Split**: Extract page ranges, even/odd pages, or burst into single pages.
*   **Info**: View detailed document information.
*   **Print**: Quick print directly from the context menu.

### 🌍 Supported Languages
*   English (Default)
*   French (français)
*   Galician (galego)
*   German (Deutsch)
*   Italian (italiano)
*   Persian (فارسی)
*   Polish (polski)
*   Portuguese (português)
*   Russian (русский)
*   Spanish (español)

## 📋 Requirements

To use all features, ensure the following tools are installed:
*   `poppler-utils` (for pdfunite, pdfinfo, pdftotext, etc.)
*   `ghostscript` (for optimization and conversions)
*   `pdfjam` / `texlive-extra-utils` (for repagination and booklet)
*   `pdf2djvu` (optional, for DjVu conversion)
*   `kdialog` (for GUI interactions)

## 🚀 Installation

### Local Installation (Recommended)
```bash
git clone https://github.com/giuseppebenigno/kde-service-menu-pdf.git
cd kde-service-menu-pdf
./install.sh
```

### System-wide Installation
```bash
sudo ./install.sh
```

## 🗑️ Uninstallation
```bash
./uninstall.sh
```

## 📄 License
Copyright (C) 2007-2026 Giuseppe Benigno

This project is licensed under the GPL-3 License - see the [doc/copyright](doc/copyright) file for details.

## ✉️ Contact
**Giuseppe Benigno** - [giuseppe.benigno@gmail.com](mailto:giuseppe.benigno@gmail.com)  
**Project Website**: [https://github.com/giuseppebenigno/kde-service-menu-pdf](https://github.com/giuseppebenigno/kde-service-menu-pdf)

---
*Maintained since 2007 for KDE 3, 4, 5, and now 6.*
