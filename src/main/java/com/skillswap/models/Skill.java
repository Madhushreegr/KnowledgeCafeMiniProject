package com.skillswap.models;

public class Skill {
    private int id;
    private int userId;
    private String skillName;
    private String description;

    public Skill() {}

    public Skill(int id, int userId, String skillName, String description) {
        this.id = id;
        this.userId = userId;
        this.skillName = skillName;
        this.description = description;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getSkillName() { return skillName; }
    public void setSkillName(String skillName) { this.skillName = skillName; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
