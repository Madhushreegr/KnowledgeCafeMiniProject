package com.skillswap.models;

public class QuizAttempt {
    private int id;
    private int userId;
    private int quizId;
    private int questionId;
    private String selectedOption;
    private boolean isCorrect;

    public QuizAttempt() {}

    public QuizAttempt(int userId, int quizId, int questionId, String selectedOption, boolean isCorrect) {
        this.userId = userId;
        this.quizId = quizId;
        this.questionId = questionId;
        this.selectedOption = selectedOption;
        this.isCorrect = isCorrect;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getQuizId() { return quizId; }
    public void setQuizId(int quizId) { this.quizId = quizId; }

    public int getQuestionId() { return questionId; }
    public void setQuestionId(int questionId) { this.questionId = questionId; }

    public String getSelectedOption() { return selectedOption; }
    public void setSelectedOption(String selectedOption) { this.selectedOption = selectedOption; }

    public boolean isCorrect() { return isCorrect; }
    public void setCorrect(boolean correct) { isCorrect = correct; }
}
