function calculateGrade(marks: number): string {
    if (marks >= 90) {
        return "A";
    } else if (marks >= 75) {
        return "B";
    } else if (marks >= 50) {
        return "C";
    } else {
        return "Fail";
    }
}

class Student {
    name: string;
    marks: number;

    constructor(name: string, marks: number) {
        this.name = name;
        this.marks = marks;
    }

    displayResult(): void {
        let grade = calculateGrade(this.marks);

        console.log("Name: " + this.name);
        console.log("Marks: " + this.marks);
        console.log("Grade: " + grade);
        console.log("--------------------");
    }
}

let student1 = new Student("Rahul", 85);
let student2 = new Student("Anita", 45);
let student3 = new Student("Karan", 92);

let students: Student[] = [student1, student2, student3];

for (let student of students) {
    student.displayResult();
}