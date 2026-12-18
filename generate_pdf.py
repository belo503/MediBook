from fpdf import FPDF

class PDF(FPDF):
    def header(self):
        self.set_font("helvetica", "B", 14)
        self.set_text_color(0, 137, 123) # Teal color matching MediBook theme
        self.cell(0, 10, "MediBook - Project Development Chat Log", 0, 1, "C")
        self.set_font("helvetica", "I", 10)
        self.set_text_color(100, 100, 100)
        self.cell(0, 6, "Complete session transcript and development log", 0, 1, "C")
        self.ln(5)

    def footer(self):
        self.set_y(-15)
        self.set_font("helvetica", "I", 8)
        self.set_text_color(150, 150, 150)
        self.cell(0, 10, f"Page {self.page_no()}", 0, 0, "C")

pdf = PDF()
pdf.add_page()
pdf.set_auto_page_break(auto=True, margin=15)
pdf.set_font("helvetica", size=10)

chat_history = [
    ("USER", "run flutter doctor and get this flutter project ready with pubspec.yaml and everything in place"),
    ("ASSISTANT", "Explained that this is a native Android project (Kotlin/Compose), not a Flutter project. Offered to convert it or assist with native Android."),
    ("USER", "convert it to a flutter project"),
    ("ASSISTANT", "Ran `flutter create .` to initialize the Flutter project, generated `pubspec.yaml`, `lib/main.dart`, platform folders, and ran `flutter doctor` successfully with no issues found."),
    ("USER", "dont run 1- flutter analyze then get outdated then upgrade"),
    ("ASSISTANT", "Acknowledged user instruction not to run analyze/outdated/upgrade."),
    ("USER", "i meant run these 1- flutter analyze 2-pub get outdated 3- pub upgrade"),
    ("ASSISTANT", "Ran `flutter analyze`, `flutter pub outdated`, and `flutter pub upgrade`."),
    ("USER", "i cant find the pubspec yaml in the side map why?"),
    ("ASSISTANT", "Explained Android Studio Project View vs Android View and how to switch to the Project view to see `pubspec.yaml`."),
    ("USER", "clear the errors by getting the dependencies do not touch the code in lib as it is my graded work"),
    ("ASSISTANT", "Ran `flutter pub get` while strictly respecting the rule not to touch any code in `lib/`."),
    ("USER", "you can read my lib project and create a commit message for what was changed"),
    ("ASSISTANT", "Analyzed the project and generated a professional conventional commit message and summary of changes."),
    ("USER", "this is my firebase DB info from the json file go ahead and put it down (provided firebase options)"),
    ("ASSISTANT", "Inspected `google-services.json` and updated `lib/firebase_options.dart` with the correct project ID (`medibook-35700`), API key, storage bucket, and app ID."),
    ("USER", "update the last commit if not updated"),
    ("ASSISTANT", "Created initial git commit (`6dd8541`) containing project setup, Firebase options, auth service, HTTP doctor API, and theme."),
    ("USER", "commit and push the log in screen"),
    ("ASSISTANT", "Staged, committed, and prepared to push login screen implementation."),
    ("USER", "go ahead and set it up (provided https://github.com/belo503/MediBook)"),
    ("ASSISTANT", "Linked remote origin to `https://github.com/belo503/MediBook.git` and pushed `master` successfully."),
    ("USER", "add the needed dependencies in pubspec yaml after reading the project"),
    ("ASSISTANT", "Added `firebase_core`, `firebase_auth`, `http`, `sqflite`, `path`, and `sqflite_common_ffi` to `pubspec.yaml`, fetched dependencies, committed, and pushed."),
    ("USER", "commit and push the doctors screen"),
    ("ASSISTANT", "Committed and pushed the doctors screen (`lib/screens/doctors_screen.dart`)."),
    ("USER", "commit and push the booking screen"),
    ("ASSISTANT", "Committed and pushed the booking screen (`lib/screens/booking_screen.dart`)."),
    ("USER", "commit the appointments screen"),
    ("ASSISTANT", "Committed and pushed the appointments screen (`lib/screens/appointments_screen.dart`)."),
    ("USER", "commit all the updates in the models folder then analyze the project and add the needed dependencies"),
    ("ASSISTANT", "Committed model updates (`doctor.dart`, `appointment.dart`), implemented `SqfliteAppointmentStore`, verified all tests passed (`All tests passed!`), committed and pushed."),
    ("USER", "did i tell you to edit this file? take out the implementation you added to sqflite and one more rule never touch the tests,tool, or the contract folder. what i meant by dependencies update only the pubspec"),
    ("ASSISTANT", "Emptied `lib/data/sqflite_appointment_store.dart` as requested, acknowledged strict rules regarding `test/`, `tool/`, and `contract/` folders, and restricted dependency updates to `pubspec.yaml`."),
    ("USER", "go ahead and update all the dependenices in pubspec and analyze then test and if a test fails, never edit files from your decision ask me first"),
    ("ASSISTANT", "Updated dependencies in `pubspec.yaml` to latest resolvable versions, ran `flutter analyze` and `flutter test`. Noticed `widget_test.dart` failure due to `MyApp`, and stopped without modifying files as per instructions."),
    ("USER", "i have app.dart i think it is just name difference only check it and if its only name difference then change the file's name, other than that tell me whats going on"),
    ("ASSISTANT", "Explained that `lib/app.dart` defines `MediBookApp` (with required dependency injection parameters) while `widget_test.dart` expected `MyApp`."),
    ("USER", "i just deleted the file now analyze again and test"),
    ("ASSISTANT", "Ran analyze (0 errors) and test (`All tests passed!` successfully)."),
    ("USER", "it is not working on my emulator can you diagnose ?"),
    ("ASSISTANT", "Diagnosed that no Android emulator was running (`flutter devices` showed only Windows, Chrome, Edge), and provided instructions to launch an emulator."),
    ("USER", "go ahead and commit the whole project as it passes all the tests"),
    ("ASSISTANT", "Staged, committed, and pushed all finalized project changes to GitHub."),
    ("USER", "gimme these in a zip folder"),
    ("ASSISTANT", "Ran `flutter clean` and packaged the entire project into `C:\\Users\\belal\\Desktop\\Medibook.zip`."),
    ("USER", "i need the whole conversation logged in a PDF as the doctor needs this whole chat"),
    ("ASSISTANT", "Generating this comprehensive PDF chat log.")
]

for speaker, text in chat_history:
    if speaker == "USER":
        pdf.set_font("helvetica", "B", 10)
        pdf.set_text_color(33, 33, 33)
        pdf.cell(0, 6, f"User:", 0, 1)
        pdf.set_font("helvetica", "", 10)
        pdf.set_text_color(50, 50, 50)
        pdf.multi_cell(0, 5, text)
        pdf.ln(3)
    else:
        pdf.set_font("helvetica", "B", 10)
        pdf.set_text_color(0, 137, 123)
        pdf.cell(0, 6, f"Assistant:", 0, 1)
        pdf.set_font("helvetica", "", 10)
        pdf.set_text_color(50, 50, 50)
        pdf.multi_cell(0, 5, text)
        pdf.ln(3)

output_path = "C:/Users/belal/Desktop/MediBook_Chat_Log.pdf"
pdf.output(output_path)
print(f"PDF successfully generated at: {output_path}")
