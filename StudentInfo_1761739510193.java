public class StudentInfo_1761739510193 {
    // 学生信息属性
    private String name;
    private int id;
    private int age;
    private String major;
    private double gpa;

    // 构造函数
    public StudentInfo_1761739510193(String name, int id, int age, String major, double gpa) {
        this.name = name;
        this.id = id;
        this.age = age;
        this.major = major;
        this.gpa = gpa;
    }

    // 默认构造函数
    public StudentInfo_1761739510193() {
        this.name = "";
        this.id = 0;
        this.age = 0;
        this.major = "";
        this.gpa = 0.0;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getId() {
        return id;
    }

    public int getAge() {
        return age;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B";
        } else if (gpa >= 2.0) {
            return "C";
        } else if (gpa >= 1.0) {
            return "D";
        } else {
            return "F";
        }
    }

    // 检查是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }

    // 更新GPA
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
        } else {
            System.out.println("Invalid GPA value. GPA should be between 0.0 and 4.0");
        }
    }

    // 显示学生信息
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + name);
        System.out.println("ID: " + id);
        System.out.println("Age: " + age);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("Grade Level: " + getGradeLevel());
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", id=" + id +
                ", age=" + age +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                ", gradeLevel='" + getGradeLevel() + '\'' +
                '}';
    }

    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        StudentInfo_1761739510193 student = (StudentInfo_1761739510193) obj;
        
        return id == student.id;
    }

    // 重写hashCode方法
    @Override
    public int hashCode() {
        return id;
    }
}