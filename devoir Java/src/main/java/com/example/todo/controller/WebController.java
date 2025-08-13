package com.example.todo.controller;

import com.example.todo.repository.TaskRepository;
import com.example.todo.repository.UserRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.transaction.annotation.Transactional;

@Controller
public class WebController {

	private final TaskRepository taskRepository;
	private final UserRepository userRepository;

	public WebController(TaskRepository taskRepository, UserRepository userRepository) {
		this.taskRepository = taskRepository;
		this.userRepository = userRepository;
	}

	@GetMapping("/tasks")
	@Transactional(readOnly = true)
	public String listTasks(Model model) {
		model.addAttribute("tasks", taskRepository.findAll());
		return "tasks";
	}

	@GetMapping("/tasks/{id}")
	@Transactional(readOnly = true)
	public String taskDetail(@PathVariable Long id, Model model) {
		var task = taskRepository.findById(id).orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));
		model.addAttribute("task", task);
		return "task-detail";
	}

	@GetMapping("/users")
	@Transactional(readOnly = true)
	public String listUsers(Model model) {
		model.addAttribute("users", userRepository.findAll());
		return "users";
	}

	@GetMapping("/users/{id}")
	@Transactional(readOnly = true)
	public String userDetail(@PathVariable Long id, Model model) {
		var user = userRepository.findById(id).orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));
		model.addAttribute("user", user);
		return "user-detail";
	}
}


