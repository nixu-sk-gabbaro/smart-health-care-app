# Smart Healthcare Assistant (Flutter + GetX)

An AI-powered prototype healthcare assistant built with **Flutter** using **MVC architecture** and **GetX** for state management.

This app demonstrates core **AI concepts** applied in a mobile app:

- **Chatbot (NLP)**: Users can describe symptoms in natural language, parsed via simple keyword extraction.
- **Knowledge Representation**: A small symptom–disease mapping dataset acts as the knowledge base.
- **Reasoning under Uncertainty**: Bayesian reasoning suggests probable diseases.
- **Machine Learning**: A simple k-NN classifier trained on synthetic data offers a second opinion.
- **Decision Rules**: Recommends basic actions (rest, visit doctor, etc.).
- **Planning**: Appointment scheduling with doctors.
- **Persistence**: Uses local storage (GetStorage) for appointments.

⚠️ **Disclaimer:** This app is for **educational purposes only** and is **not a medical device**. Do not use it for real medical decision-making.

---

## Features
- 💬 **Chat Interface**: Interactive chatbot to collect symptoms and provide probable diagnoses.
- 🧠 **AI Diagnosis**: Bayesian and k-NN reasoning.
- 📋 **Recommendations**: Suggests actions based on diagnosis.
- 📅 **Appointment Scheduler**: Book doctor appointments.
- 💾 **Persistence**: Appointments are stored locally and survive restarts.

---

## Project Structure (MVC + GetX)
```
lib/
  main.dart              # App entry point + routes
  models/                # Data models (Disease, Symptom)
  data/knowledge_base.dart # Symptom-disease dataset
  services/              # Diagnosis + Storage services
  controllers/           # ChatController, AppointmentController
  views/                 # ChatView, AppointmentView (UI)
```

---

## Installation

1. Clone the repo or create a new Flutter project and copy the code.
2. Replace `pubspec.yaml` with the provided one.
3. Run:
   ```bash
   flutter pub get
   flutter run
   ```

---

## Usage
- Open the app → default screen is **Chat**.
- Type symptoms like:
  > *"I have fever, cough and fatigue"*
- The chatbot replies with **probable diseases** (Bayesian + k-NN results) and **recommended actions**.
- Navigate to **Appointments** via the calendar icon in the AppBar to schedule doctor visits.

---

## Dependencies
- [get](https://pub.dev/packages/get) – state management & routing
- [get_storage](https://pub.dev/packages/get_storage) – local persistence
- [intl](https://pub.dev/packages/intl) – date/time formatting

---

## Extensions / Future Work
- 🔗 **Backend Integration**: Connect to a Python FastAPI server running scikit-learn for real ML models.
- 📊 **Larger Dataset**: Use open-source medical datasets.
- 🔒 **Authentication & Profiles**: Patient login, doctor database.
- 🌐 **Privacy**: Ensure compliance with healthcare data standards.

---

## Example Screenshots (to add after running the app)
- Chat screen with symptom input.
- Diagnosis response with recommendations.
- Appointment scheduling screen.

---

## License
This project is provided for academic/educational purposes under the MIT license.
# smart-health-care-app
