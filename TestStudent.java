public class TestStudent {
    public static void main(String[] args) {
        // 创建一个StudentInfo_1761739510193类的实例
        StudentInfo_1761739510193 student = new StudentInfo_1761739510193("张三", 1001, 20, "计算机科学", 3.8);
        
        // 显示学生信息
        student.displayInfo();
        
        // 测试方法
        System.out.println("\n是否为优秀学生: " + student.isExcellentStudent());
        System.out.println("成绩等级: " + student.getGradeLevel());
        
        // 更新GPA
        student.updateGpa(3.9);
        System.out.println("更新后的GPA: " + student.getGpa());
        
        // 测试toString方法
        System.out.println("\n使用toString方法: " + student.toString());
    }
}