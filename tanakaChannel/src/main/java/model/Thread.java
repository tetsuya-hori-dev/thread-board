package model;

import java.io.Serializable;

public class Thread implements Serializable{
	private int threadId;//threadID
	private String title;//スレッドタイトル
	private String text;//1スレ
	
	public int getThreadId() {return threadId;}
	public String getTitle()    {return title;}
	public String getText() {return text;}
	
	public Thread() {}
	
	public Thread(String title, String text) {
		this.title    = title;
		this.text     = text;
	}
	
	public Thread(int threadId, String title, String text) {
		this.threadId = threadId;
		this.title    = title;
		this.text     = text;
	}
}
