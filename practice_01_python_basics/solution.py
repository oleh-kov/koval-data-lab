"""
Приклад виконання практичного завдання з Python.
Тема: базові операції зі списками, словниками та функціями.
"""

students = [
    {"name": "Anna", "course": "Python", "score": 92},
    {"name": "Oleh", "course": "SQL", "score": 78},
    {"name": "Ira", "course": "Python", "score": 85},
    {"name": "Max", "course": "Power BI", "score": 64},
]


def get_average_score(students_list):
    total_score = sum(student["score"] for student in students_list)
    return round(total_score / len(students_list), 2)


def get_best_student(students_list):
    return max(students_list, key=lambda student: student["score"])


def get_students_by_course(students_list, course_name):
    return [
        student for student in students_list
        if student["course"] == course_name
    ]


average_score = get_average_score(students)
best_student = get_best_student(students)
python_students = get_students_by_course(students, "Python")

print("Average score:", average_score)
print("Best student:", best_student)
print("Python students:", python_students)
