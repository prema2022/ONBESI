package net.esi.model;

import java.sql.Timestamp;

public class AnalysisResult {
    private int id;
    private int newsId;
    private String cluster;
    private int sentimentScore;
    private int relevanceScore;
    private double esiValue;
    private Timestamp analyzedOn;

    // Extra field to display related news title
    private String newsTitle;

    public AnalysisResult() {}

    public AnalysisResult(int newsId, String cluster, int sentimentScore, int relevanceScore, double esiValue) {
        this.newsId = newsId;
        this.cluster = cluster;
        this.sentimentScore = sentimentScore;
        this.relevanceScore = relevanceScore;
        this.esiValue = esiValue;
    }

    // Getters and setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getNewsId() { return newsId; }
    public void setNewsId(int newsId) { this.newsId = newsId; }

    public String getCluster() { return cluster; }
    public void setCluster(String cluster) { this.cluster = cluster; }

    public int getSentimentScore() { return sentimentScore; }
    public void setSentimentScore(int sentimentScore) { this.sentimentScore = sentimentScore; }

    public int getRelevanceScore() { return relevanceScore; }
    public void setRelevanceScore(int relevanceScore) { this.relevanceScore = relevanceScore; }

    public double getEsiValue() { return esiValue; }
    public void setEsiValue(double esiValue) { this.esiValue = esiValue; }

    public Timestamp getAnalyzedOn() { return analyzedOn; }
    public void setAnalyzedOn(Timestamp analyzedOn) { this.analyzedOn = analyzedOn; }

    public String getNewsTitle() { return newsTitle; }
    public void setNewsTitle(String newsTitle) { this.newsTitle = newsTitle; }
}
