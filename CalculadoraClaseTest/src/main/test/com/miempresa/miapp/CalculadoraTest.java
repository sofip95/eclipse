package main.test.com.miempresa.miapp;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import main.java.com.miempresa.miapp.Calculadora;

class CalculadoraTest {
Calculadora calc;

	//se ejecuta antes de cada test
	@BeforeEach
	void antes() {
		calc = new Calculadora();
	}
	
	//se ejecuta despues de cada test
	@AfterEach
	void despues() {
		System.out.println("Test terminado");
	}
	
	@DisplayName("Probando suma")
	@Test
	void testSumar() {
		double resultado = calc.sumar(3, 1);
		assertEquals(resultado, 4);
	}
	
	@DisplayName("Probando resta")
	@Test
	void testRestar() {
		double resultado = calc.restar(3, 1);
		assertEquals(resultado, 2);
	}
	
	@DisplayName("Probando multiplicacion")
	@Test
	void testMultiplicar() {
		double resultado = calc.multiplicar(3, 1);
		assertEquals(resultado, 3);
	}
	
	@DisplayName("Probando division con excepcion")
	@Test
	void testDivisionExcepcion() {
		 assertThrows( IllegalArgumentException.class,
		   () -> {
			 		calc.dividir(4, 0); 
			     },
		   "Deberia lanzar IllegalArgumentException"
		 );
		 
	}
	
	@DisplayName("Probando division")
	@Test
	void testDivision() {
		double resultado = calc.dividir(10, 2);
		assertEquals(resultado, 5);
	}
}
