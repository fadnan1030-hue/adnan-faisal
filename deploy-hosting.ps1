# Copies the latest dashboard + PM Suite into the hosting folder and deploys
# them to Firebase Hosting, and pushes the current Firestore security rules.
# Run this any time either file (or firestore.rules) changes and you want
# the live link (https://adnanfais.web.app) updated.
Copy-Item "Descon AP-AMC Progress & KPIs monitoring.html" "hosting\index.html" -Force
Copy-Item "Descon PM Suite.html" "hosting\Descon PM Suite.html" -Force
npx firebase-tools@latest deploy --only hosting,firestore:rules
