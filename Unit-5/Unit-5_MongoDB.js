// ============================================================================
// Unit 5: Database Programming, Security and Modern Database Applications
// Practical 5 (Part B): Hospital Management System Using MongoDB
// Student Name: Harshal | Roll Number: RU-25-10559
// Target Shell: mongosh (MongoDB Shell)
// Run Command : mongosh --file Unit-5_MongoDB.js
// ============================================================================

// 1. Create / switch to database HospitalDB
db = db.getSiblingDB("HospitalDB");
print("=== 1. Selected Database: " + db.getName() + " ===");

// Reset collections if re-running script to keep execution idempotent
db.patients.drop();
db.doctors.drop();
db.appointments.drop();

// 2. Create collections: patients, doctors, and appointments
db.createCollection("patients");
db.createCollection("doctors");
db.createCollection("appointments");
print("=== 2. Created Collections: " + db.getCollectionNames().join(", ") + " ===");

// 3. Insert at least 5 documents into each collection
db.patients.insertMany([
    {
        patient_id: 1,
        patient_name: "Harshal",
        age: 20,
        gender: "Male",
        blood_group: "O+",
        city: "Raipur",
        admitted: false
    },
    {
        patient_id: 2,
        patient_name: "Ananya Sharma",
        age: 34,
        gender: "Female",
        blood_group: "A+",
        city: "Nagpur",
        admitted: true
    },
    {
        patient_id: 3,
        patient_name: "Rohan Verma",
        age: 45,
        gender: "Male",
        blood_group: "B+",
        city: "Pune",
        admitted: true
    },
    {
        patient_id: 4,
        patient_name: "Meera Joshi",
        age: 62,
        gender: "Female",
        blood_group: "AB+",
        city: "Raipur",
        admitted: false
    },
    {
        patient_id: 5,
        patient_name: "Aditya Patel",
        age: 28,
        gender: "Male",
        blood_group: "O-",
        city: "Ahmedabad",
        admitted: false
    },
    {
        patient_id: 6,
        patient_name: "Kavita Iyer",
        age: 51,
        gender: "Female",
        blood_group: "B-",
        city: "Bhopal",
        admitted: true
    }
]);

db.doctors.insertMany([
    {
        doctor_id: 101,
        doctor_name: "Dr. Arvind Mehta",
        specialization: "Cardiology",
        experience_years: 16,
        consultation_fee: 800
    },
    {
        doctor_id: 102,
        doctor_name: "Dr. Priya Deshmukh",
        specialization: "Neurology",
        experience_years: 12,
        consultation_fee: 900
    },
    {
        doctor_id: 103,
        doctor_name: "Dr. Rajesh Nair",
        specialization: "Orthopedics",
        experience_years: 14,
        consultation_fee: 700
    },
    {
        doctor_id: 104,
        doctor_name: "Dr. Sneha Kulkarni",
        specialization: "Pediatrics",
        experience_years: 9,
        consultation_fee: 600
    },
    {
        doctor_id: 105,
        doctor_name: "Dr. Vikram Rao",
        specialization: "General Medicine",
        experience_years: 11,
        consultation_fee: 500
    }
]);

db.appointments.insertMany([
    {
        appointment_id: 1001,
        patient_id: 1,
        doctor_id: 101,
        appointment_date: "2026-10-05",
        status: "Scheduled",
        fee: 800
    },
    {
        appointment_id: 1002,
        patient_id: 2,
        doctor_id: 102,
        appointment_date: "2026-10-06",
        status: "Scheduled",
        fee: 900
    },
    {
        appointment_id: 1003,
        patient_id: 3,
        doctor_id: 103,
        appointment_date: "2026-10-06",
        status: "Completed",
        fee: 700
    },
    {
        appointment_id: 1004,
        patient_id: 4,
        doctor_id: 101,
        appointment_date: "2026-10-07",
        status: "Scheduled",
        fee: 800
    },
    {
        appointment_id: 1005,
        patient_id: 5,
        doctor_id: 105,
        appointment_date: "2026-10-08",
        status: "Completed",
        fee: 500
    },
    {
        appointment_id: 1006,
        patient_id: 6,
        doctor_id: 104,
        appointment_date: "2026-10-09",
        status: "Cancelled",
        fee: 600
    }
]);

print("=== 3. Document Counts After Insert ===");
print("patients: " + db.patients.countDocuments() +
      ", doctors: " + db.doctors.countDocuments() +
      ", appointments: " + db.appointments.countDocuments());

// 4. Retrieve patient details using find()
print("\n=== 4A. All Patients (find()) ===");
db.patients.find({}, { _id: 0 }).forEach(printjson);

print("\n=== 4B. Filtered Patients (age >= 30) ===");
db.patients.find(
    { age: { $gte: 30 } },
    { _id: 0, patient_id: 1, patient_name: 1, age: 1, gender: 1, city: 1 }
).sort({ age: 1 }).forEach(printjson);

// 5. Demonstrate Update and Delete
print("\n=== 5A. Update Patient (patient_id: 1 -> admitted: true, age: 21) ===");
const updateRes = db.patients.updateOne(
    { patient_id: 1 },
    { $set: { admitted: true, age: 21 } }
);
printjson(updateRes);
printjson(db.patients.findOne({ patient_id: 1 }, { _id: 0 }));

print("\n=== 5B. Delete Cancelled Appointment (appointment_id: 1006) ===");
const deleteRes = db.appointments.deleteOne({ appointment_id: 1006, status: "Cancelled" });
printjson(deleteRes);
print("Remaining appointments count: " + db.appointments.countDocuments());

// 6. Demonstrate MongoDB Aggregation
print("\n=== 6A. Aggregation: Appointments & Revenue Per Doctor ($lookup + $group + $sort) ===");
db.appointments.aggregate([
    {
        $lookup: {
            from: "doctors",
            localField: "doctor_id",
            foreignField: "doctor_id",
            as: "doctor_info"
        }
    },
    { $unwind: "$doctor_info" },
    {
        $group: {
            _id: "$doctor_id",
            doctor_name: { $first: "$doctor_info.doctor_name" },
            specialization: { $first: "$doctor_info.specialization" },
            total_appointments: { $sum: 1 },
            total_fees: { $sum: "$fee" }
        }
    },
    { $sort: { total_appointments: -1, total_fees: -1 } }
]).forEach(printjson);

print("\n=== 6B. Aggregation: Patient Count & Average Age by Gender ===");
db.patients.aggregate([
    {
        $group: {
            _id: "$gender",
            patient_count: { $sum: 1 },
            average_age: { $avg: "$age" },
            min_age: { $min: "$age" },
            max_age: { $max: "$age" }
        }
    },
    {
        $project: {
            _id: 0,
            gender: "$_id",
            patient_count: 1,
            average_age: { $round: ["$average_age", 2] },
            min_age: 1,
            max_age: 1
        }
    }
]).forEach(printjson);
