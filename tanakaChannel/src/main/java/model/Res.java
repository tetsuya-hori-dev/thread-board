package model;

import java.io.Serializable;

public class Res implements Serializable{
	private int    threadId;//threadID
	private String userName;//ユーザー名
	private String text;    //つぶやき内容
	
	public int    getThreadId() {return threadId;}
	public String getUserName() {return userName; }
	public String getText() {return text; }
	
	public Res() {}
	
	public Res(String userName, String text) {
		this.userName = userName;
		this.text = text;
	}
	
	public Res(int threadId, String userName, String text) {
		this.threadId = threadId;
		this.userName = userName;
		this.text     = text;
	}
}
