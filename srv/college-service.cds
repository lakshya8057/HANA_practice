using com.college as db from '../db/schema';

service CollegeService {

    entity Students    as projection on db.Students;
    entity Courses     as projection on db.Courses;
    entity Enrollments as projection on db.Enrollments;
}