namespace com.college;

entity Students {
    key ID          : UUID;
    rollNumber      : String(20);
    firstName       : String(50);
    lastName        : String(50);
    email           : String(100);
    phone           : String(15);
    department      : String(50);
    semester        : Integer;
    admissionYear   : Integer;
    isActive        : Boolean default true;
}

entity Courses {
    key ID          : UUID;
    courseCode      : String(20);
    courseName      : String(100);
    department      : String(50);
    credits         : Integer;
    maxStudents     : Integer;
    instructor      : String(100);
    isElective      : Boolean default false;
}

entity Enrollments {
    key ID          : UUID;
    student         : Association to Students;
    course          : Association to Courses;
    enrollmentDate  : Date;
    grade           : String(5);
    attendance      : Decimal(5,2);
    status          : String(20) default 'Active';
}