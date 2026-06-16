namespace com.college;

entity Students {
    key ID          : UUID;
    @title: 'rollNumber'
    rollNumber      : String(20);
    @title: 'firstName'
    firstName       : String(50);
    @title: 'lastName'
    lastName        : String(50);
    @title: 'email'
    email           : String(100);
    @title: 'phone'
    phone           : String(15);
    @title: 'department'
    department      : String(50);
    @title: 'semester'
    semester        : Integer;
    @title: 'admissionYear'
    admissionYear   : Integer;
    @title: 'isActive'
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