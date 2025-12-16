package com.example.ocana_turistica.config

object ApiConstants {
    // Cambiar según el entorno
    // Desarrollo local: http://10.0.2.2:8000/api/v1 (Android Emulator)
    // Desarrollo local (dispositivo físico): http://TU_IP_LOCAL:8000/api/v1
    // Producción: https://tu-api.railway.app/api/v1
    const val BASE_URL = "http://10.0.2.2:8000/api/v1"
    
    // Endpoints
    const val HEALTH = "/health"
    const val AUTH = "/auth"
    const val USERS = "/users"
    const val PLACES = "/places"
    const val ROUTES = "/routes"
}

