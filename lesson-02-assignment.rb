#  ------------------------------------------------------------------------------------------
#  Angel Cruz 
#  Ruby on Rails Course: Lesson 2 Assignment 
#  Note: Please let me know if there are any shortcuts or any feedback on 
#        code!
#  ------------------------------------------------------------------------------------------


#  Question 1: For each CodingClass, create a new Course record for that class in the Spring 2026 trimester.

#Assign spring_2026 to Spring 2026 Trimester
Trimester.create(year: '2026', term: 'Spring', application_deadline: '2026-02-15', start_date: "2026-03-01", end_date: "2026-06-30")

spring_2026 = Trimester.find_by(id: 8)
max_enrollment_25 = 25

coding_courses = CodingClass.all

coding_courses.each do |codingclass|
  Course.create(coding_class_id: codingclass.id, trimester_id: spring_2026.id, max_enrollment: max_enrollment_25)
end


#  ------------------------------------------------------------------------------------------


#  Question 2: Enroll student and assign student to mentor with 2 or less students 

## Create student and enroll 
intro_spring_26 = Course.find_by(id: 37)

Student.create(first_name: 'Angel', last_name: 'Cruz', email: 'angel@mail.com')
angel = Student.find_by(first_name: 'Angel')

Enrollment.create(course_id: intro_spring_26.id, student_id: angel.id)

angel_enrolled = Enrollment.find_by(id: 92)

## Find mentor with 2 or less students 
open_mentor = MentorEnrollmentAssignment.group(:mentor_id).having('COUNT(*) <= 2').pluck(:mentor_id)

## Assign that mentor to that student 
MentorEnrollmentAssignment.create(mentor_id: open_mentor.first, enrollment_id: angel_enrolled.id)


#  ------------------------------------------------------------------------------------------


#  Question 3: Describe your project

# I want to run a small movie theater. In my small theather, I will show multiple films. 
# There will be three showtimes: morning, evening, and night. Customers will be able to 
# purchase one or more tickets for films. I will own two screens, one IMax screen 
# and a regular screen. This means everyday, there would have been 6 films shown.  


#  ------------------------------------------------------------------------------------------
 

# Question 4: Design the data model for your project

## *Please see lesson-02-erd.png attached*


#  ------------------------------------------------------------------------------------------