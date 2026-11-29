package com.axsos.burgertracker.models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "bragertrackers")
public class Burger {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
	@NotBlank
    @Size(max = 200)
	private String burgerName;
	@NotBlank
    @Size(max = 200)
	private String resturantName;
	@Min(1)
	@Max(5)
	private int rating;
	@NotBlank
    @Size(min = 5, max = 200)
    @Column(columnDefinition="TEXT")
    private String note;
	
	public String getBurgerName() {
		return burgerName;
	}
	public void setBurgerName(String burgerName) {
		this.burgerName = burgerName;
	}
	public String getResturantName() {
		return resturantName;
	}
	public void setResturantName(String resturantName) {
		this.resturantName = resturantName;
	}
	public int getRating() {
		return rating;
	}
	public void setRating(int rating) {
		this.rating = rating;
	}
	public String getNote() {
		return note;
	}
	public void setNote(String note) {
		this.note = note;
	}
	public Burger() {
		
	}
	
	public Burger( String burgerName,String resturantName,
			int rating, String note) {
		this.burgerName = burgerName;
		this.resturantName = resturantName;
		this.rating = rating;
		this.note = note;
	}
	public Long getId() {
		return id;
	}
	
	
}
