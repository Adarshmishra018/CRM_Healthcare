package in.sp.main.exception;

import in.sp.main.dto.ApiResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.ResponseStatus;

import jakarta.servlet.http.HttpServletRequest;

@ControllerAdvice
public class GlobalExceptionHandler {

    // Handles REST endpoints (URL starts with /api)
    @ExceptionHandler(ResourceNotFoundException.class)
    @ResponseBody
    public ResponseEntity<ApiResponse<String>> handleNotFound(ResourceNotFoundException ex, HttpServletRequest request) {
        if (request.getRequestURI().startsWith("/api")) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error(ex.getMessage()));
        }
        throw ex; // Delegate to MVC error page if web view
    }

    @ExceptionHandler(IllegalArgumentException.class)
    @ResponseBody
    public ResponseEntity<ApiResponse<String>> handleBadRequest(IllegalArgumentException ex, HttpServletRequest request) {
        if (request.getRequestURI().startsWith("/api")) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(ApiResponse.error(ex.getMessage()));
        }
        throw ex;
    }

    // Fallback for general unhandled exceptions
    @ExceptionHandler(Exception.class)
    public Object handleGlobalException(Exception ex, HttpServletRequest request, Model model) {
        if (request.getRequestURI().startsWith("/api")) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(ApiResponse.error("Internal Server Error: " + ex.getMessage()));
        }
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }
}
