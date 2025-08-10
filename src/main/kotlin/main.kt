import kotlinx.browser.document
import kotlinx.browser.window

fun main() {
    println("Hello from Kotlin/JS!")
    
    // Get an element from the HTML document
    val root = document.getElementById("root")
    
    // Check if the element exists and update its content
    if (root != null) {
        root.textContent = "Hello from Kotlin/JS!1"
    }
}
