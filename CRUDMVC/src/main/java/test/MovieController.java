package test;

import java.util.List;
import java.util.jar.Attributes;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
@Controller
public class MovieController {
	
	DatabaseLogic databaseLogic;
	public MovieController(DatabaseLogic databaseLogic) {
		this.databaseLogic=databaseLogic;
	}
	@GetMapping("/")
		public String loadMain() {
			return  "Main.jsp";
		}
	
	@GetMapping("/add-movie")
	public String addmovie() {
		return  "Add.jsp";
	}
	
	
		
	@PostMapping("/add-movie")
	public String addMovie(Movie movie,RedirectAttributes attributes) {
		databaseLogic.save(movie);
		attributes.addFlashAttribute("message","Data added Successfully!!");
		return "redirect:/";
	}
	
	
@GetMapping("/view")
	public String viewMovies(ModelMap map) {
		List <Movie> movies=databaseLogic.getMovies();
		
		map.put("movies",movies);
		return "View.jsp";
	}


@GetMapping("/delete")
public String delete (@RequestParam("id")int id,RedirectAttributes attributes) {
	databaseLogic.delete(id);
	attributes.addFlashAttribute("message","deleted succesfully!!");
	
	return "redirect:/view";
	
	
	
}
@GetMapping("/edit")
public String edit(@RequestParam("id") int id,ModelMap map) {
	Movie movie=databaseLogic.getMovie(id);
	map.put("movie", movie);
	return "Edit.jsp";
}
@PostMapping("/update-movie")
public String updateMovie(Movie movie,RedirectAttributes attributes) {
	databaseLogic.update(movie);
	attributes.addFlashAttribute("message","Data Updated Successfully!!");
	return "redirect:/view";
}




	}


