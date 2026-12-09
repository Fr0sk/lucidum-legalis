import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucidum_legalis/data/version.dart';
import 'package:flutter_mdi_icons/flutter_mdi_icons.dart';

class Fonts {
  static const logo = GoogleFonts.parisienne;
}

class App {
  static const title = 'Lucidum Legalis';
  static const companyName = 'Fr0sk Labs';
  static const version = Version(1, 2, 0);

  static const windowMinSize = Size(1150, 600);
  static const sidebarWidth = 250.0;

  static const tooltipWait = Duration(milliseconds: 800);
}

class Widgets {
  static const largeButtonWidth = 100.0;
}

class Locales {
  static const en = Locale('en');
  static const pt = Locale('pt', 'PT');
}

class AppColors {
  static const backdropColor = Color.fromARGB(100, 0, 0, 0);
}

class AppIcons {
  static const add = Icon(Mdi.plusCircle);
  static const edit = Icon(Mdi.pencil);
  static const save = Icon(Mdi.contentSave);
  static const delete = Icon(Mdi.trashCan);
  static const search = Icon(Mdi.magnify);

  static const client = Icon(Mdi.account);
  static const clientCompany = Icon(Mdi.officeBuilding);
  static const clientSettings = Icon(Mdi.accountCog);
  static const clientCompanySettings = Icon(Mdi.officeBuildingCog);
  static const addClient = Icon(Mdi.accountPlus);

  static const lawsuit = Icon(Mdi.fileDocumentOutline);
  static const lawsuiteOpened = Icon(
    Mdi.fileDocumentOutline,
    color: Colors.blue,
  );
  static const lawsuiteWaiting = Icon(
    Mdi.fileClockOutline,
    color: Colors.blueGrey,
  );
  static const lawsuiteClosed = Icon(
    Mdi.fileCertificateOutline,
    color: Colors.green,
  );
  static const lawsuiteAttention = Icon(
    Mdi.fileAlertOutline,
    color: Colors.orange,
  );
  static const lawsuiteOpenedDisabled = Icon(
    Mdi.fileDocumentOutline,
    color: Colors.grey,
  );
  static const lawsuiteWaitingDisabled = Icon(
    Mdi.fileClockOutline,
    color: Colors.grey,
  );
  static const lawsuiteClosedDisabled = Icon(
    Mdi.fileCertificateOutline,
    color: Colors.grey,
  );
  static const lawsuiteAttentionDisabled = Icon(
    Mdi.fileAlertOutline,
    color: Colors.grey,
  );
  static const addLawsuite = Icon(Mdi.filePlus);
  static const lawsuiteSettings = Icon(Mdi.fileCog);
  static const lawsuiteSearch = Icon(Mdi.fileSearch);
  static const lawsuiteRemoveAssociation = Icon(Mdi.fileRemoveOutline);

  static const reminderAdd = Icon(Mdi.clipboardTextClock);
  static const reminderDeadline = Icon(Mdi.calendarClockOutline);
  static const reminderRemainingTime = Icon(Mdi.timerOutline);

  static const information = Icon(Mdi.information);
  static const files = Icon(Mdi.folder);
  static const notes = Icon(Mdi.noteMultiple);
  static const addNnote = Icon(Mdi.notePlus);
  static const loading = Icon(Mdi.loading);
  static const close = Icon(Mdi.close);
  static const settings = Icon(Mdi.cog);
  static const back = Icon(Mdi.arrowLeft);
  static const folder = Icon(Mdi.folder);
  static const fileUnkown = Icon(Mdi.fileQuestion);
  static const fileAdd = Icon(Mdi.filePlus);
  static const fileUpload = Icon(Mdi.fileUpload);
  static const copy = Icon(Mdi.contentCopy);
  static const cut = Icon(Mdi.contentCut);
  static const paste = Icon(Mdi.contentPaste);
  static const notification = Icon(Mdi.bell);

  static const fileWordColored = Icon(
    Mdi.fileWord,
    color: Colors.indigo,
  );
  static const fileExcelColored = Icon(
    Mdi.fileExcel,
    color: Colors.green,
  );
  static const filePowerpointColored = Icon(
    Mdi.filePowerpoint,
    color: Colors.orange,
  );
  static const filePdfColored = Icon(
    Mdi.filePdfBox,
    color: Colors.red,
  );
  static const fileImageColored = Icon(
    Mdi.fileImage,
    color: Colors.cyan,
  );
  static const fileMusicColored = Icon(
    Mdi.fileMusic,
    color: Colors.lightBlue,
  );
  static const folderColored = Icon(
    Mdi.folder,
    color: Colors.amber,
  );
  static const folderAddColored = Icon(
    Mdi.folderPlus,
    color: Colors.amber,
  );
  static const folderOpenColored = Icon(
    Mdi.folderOpen,
    color: Colors.amber,
  );
  static const textFileColored = Icon(
    Mdi.stickerTextOutline,
    color: Colors.blueGrey,
  );
}

class Mappings {
  static const filesIcons = {
    '.doc': AppIcons.fileWordColored,
    '.docx': AppIcons.fileWordColored,
    '.xls': AppIcons.fileExcelColored,
    '.xlsx': AppIcons.fileExcelColored,
    '.ppt': AppIcons.filePowerpointColored,
    '.pptx': AppIcons.filePowerpointColored,
    '.pdf': AppIcons.filePdfColored,
    '.png': AppIcons.fileImageColored,
    '.jpg': AppIcons.fileImageColored,
    '.jpeg': AppIcons.fileImageColored,
    '.bmp': AppIcons.fileImageColored,
    '.mp3': AppIcons.fileMusicColored,
    '.wav': AppIcons.fileMusicColored,
    '.txt': AppIcons.textFileColored,
  };
}
