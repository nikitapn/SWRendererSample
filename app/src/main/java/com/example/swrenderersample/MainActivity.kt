package com.example.swrenderersample

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.fillMaxSize
import androidx.tv.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.tooling.preview.Preview
import androidx.tv.material3.ExperimentalTvMaterial3Api
import androidx.tv.material3.Surface
import com.example.swrenderersample.ui.theme.SWRendererSampleTheme

class MainActivity : ComponentActivity() {
    
    private external fun stringFromJNI(): String
    private external fun initSDL(): Boolean
    private external fun quitSDL()
    
    companion object {
        init {
            System.loadLibrary("swrenderersample")
        }
    }
    
    @OptIn(ExperimentalTvMaterial3Api::class)
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            var sdlVersion by remember { mutableStateOf("Loading...") }
            var sdlInitialized by remember { mutableStateOf(false) }
            
            LaunchedEffect(Unit) {
                try {
                    sdlVersion = stringFromJNI()
                    sdlInitialized = initSDL()
                } catch (e: Exception) {
                    sdlVersion = "Error: ${e.message}"
                }
            }
            
            SWRendererSampleTheme {
                Surface(
                    modifier = Modifier.fillMaxSize(),
                    shape = RectangleShape
                ) {
                    Greeting(
                        message = if (sdlInitialized) 
                            "SDL Ready!\n$sdlVersion" 
                        else 
                            sdlVersion
                    )
                }
            }
        }
    }
    
    override fun onDestroy() {
        super.onDestroy()
        try {
            quitSDL()
        } catch (e: Exception) {
            // Ignore
        }
    }
}

@Composable
fun Greeting(message: String, modifier: Modifier = Modifier) {
    Text(
        text = message,
        modifier = modifier
    )
}

@Preview(showBackground = true)
@Composable
fun GreetingPreview() {
    SWRendererSampleTheme {
        Greeting("SDL Version: 3.0.0")
    }
}