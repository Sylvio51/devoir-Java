package com.example.todo.controller;

import com.example.todo.model.Task;
import com.example.todo.model.User;
import com.example.todo.repository.TaskRepository;
import com.example.todo.repository.UserRepository;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class ApiController {

	private final TaskRepository taskRepository;
	private final UserRepository userRepository;

	public ApiController(TaskRepository taskRepository, UserRepository userRepository) {
		this.taskRepository = taskRepository;
		this.userRepository = userRepository;
	}

	// USERS CRUD
	@GetMapping("/users")
	public List<User> getUsers() { return userRepository.findAll(); }

	@GetMapping("/users/{id}")
	public User getUser(@PathVariable Long id) { return userRepository.findById(id).orElseThrow(); }

	@PostMapping("/users")
	@ResponseStatus(HttpStatus.CREATED)
	public User createUser(@RequestBody User user) { return userRepository.save(user); }

	@PutMapping("/users/{id}")
	public User updateUser(@PathVariable Long id, @RequestBody User payload) {
		User u = userRepository.findById(id).orElseThrow();
		u.setName(payload.getName());
		u.setEmail(payload.getEmail());
		return userRepository.save(u);
	}

	@DeleteMapping("/users/{id}")
	@ResponseStatus(HttpStatus.NO_CONTENT)
	public void deleteUser(@PathVariable Long id) { userRepository.deleteById(id); }

	// TASKS CRUD
	@GetMapping("/tasks")
	public List<Task> getTasks() { return taskRepository.findAll(); }

	@GetMapping("/tasks/{id}")
	public Task getTask(@PathVariable Long id) { return taskRepository.findById(id).orElseThrow(); }

	@PostMapping("/tasks")
	@ResponseStatus(HttpStatus.CREATED)
	public Task createTask(@RequestBody Task payload) {
		// ensure user exists if provided
		if (payload.getUser() != null && payload.getUser().getId() != null) {
			User user = userRepository.findById(payload.getUser().getId()).orElseThrow();
			payload.setUser(user);
		}
		return taskRepository.save(payload);
	}

	@PutMapping("/tasks/{id}")
	public Task updateTask(@PathVariable Long id, @RequestBody Task payload) {
		Task t = taskRepository.findById(id).orElseThrow();
		t.setTitle(payload.getTitle());
		t.setDone(payload.isDone());
		if (payload.getUser() != null && payload.getUser().getId() != null) {
			User user = userRepository.findById(payload.getUser().getId()).orElseThrow();
			t.setUser(user);
		}
		return taskRepository.save(t);
	}

	@DeleteMapping("/tasks/{id}")
	@ResponseStatus(HttpStatus.NO_CONTENT)
	public void deleteTask(@PathVariable Long id) { taskRepository.deleteById(id); }
}


