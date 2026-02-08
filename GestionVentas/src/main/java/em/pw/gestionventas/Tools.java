package em.pw.gestionventas;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.util.Arrays;

import jakarta.servlet.http.HttpServletRequest;

public class Tools {

	public static String arrayToString(int [] array) throws IOException {
		
		String result = "";
		String param = Arrays.toString(array);
		param = param.substring(1, param.length()-1);//removing enclosing []
		result = URLEncoder.encode(param, "utf-8");
		return result;
	}
	
	public static String [] stringToArray(String str) throws UnsupportedEncodingException {
		String encriptedArray = str;
		String decArray = URLDecoder.decode(encriptedArray,"utf-8");
		//Now you can parse the list into an Integer list
		String[] var_array = decArray.split(",");
		return var_array;
	}
	
	/*public static void printObjectOnJson(Object o) {
		Gson gson = new Gson();
    	gson.toJson(o);
    	String json = gson.toString();
    	System.out.println(json);
	}*/
	
	public static String getBaseUrlFromRequest(HttpServletRequest request) {
		String url = request.getRequestURL().toString();
	    return url;
	}
	
	public static String getUrlFromRequest(HttpServletRequest request) {
		String url = request.getRequestURL().toString();
	    String baseURL = url.substring(0, url.length() - request.getRequestURI().length()) + request.getContextPath() + "/";
	    return baseURL;
	}

}
