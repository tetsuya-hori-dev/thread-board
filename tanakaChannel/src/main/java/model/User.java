package model;

import java.io.Serializable;

public class User implements Serializable{
	private String name;//ユーザー名
	
	public User() {}
	
	public User(String name) {
		this.name = name;
	}
	
	public String getName() {return name; }
}
