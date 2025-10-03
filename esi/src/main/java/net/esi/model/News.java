package net.esi.model;

import java.sql.Timestamp;

public class News {
	
	private int id;
    private String title;
    private String content;
    private String category;
    private Timestamp dateAdded;
    
    public News() {}

    public News(int id, String title, String content, String category) {
    	this.id = id;
    	this.title = title;
    	this.content = content;
    	this.category = category;
    }
    public News(String title, String content, String category) {
        this.title = title;
        this.content = content;
        this.category = category;
    }

	public News(int id, String title, String content, String category, Timestamp dateAdded) {
		super();
		this.id = id;
		this.title = title;
		this.content = content;
		this.category = category;
		this.dateAdded = dateAdded;
	}
    
    
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
	}
	public String getCategory() {
		return category;
	}
	public void setCategory(String category) {
		this.category = category;
	}

	public Timestamp getDateAdded() {
		return dateAdded;
	}

	public void setDateAdded(Timestamp dateAdded) {
		this.dateAdded = dateAdded;
	}


    
    

}
