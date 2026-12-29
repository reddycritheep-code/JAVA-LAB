public class Student {
    // These are instance fields stored as part of each Student object on the heap.
    private final String name;
    private final int id;
    private final Course course;

    public Student(String name, int id, Course course) {
        this.name = name;
        this.id = id;
        this.course = course;
    }

    public String getName() {
        return name;
    }

    public int getId() {
        return id;
    }

    public Course getCourse() {
        return course;
    }
}
