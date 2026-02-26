package com.example.notessync.ui

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch
import org.eclipse.jgit.api.Git
import org.eclipse.jgit.transport.UsernamePasswordCredentialsProvider
import java.io.File

class SyncViewModel : ViewModel() {
    private val _syncStatus = MutableStateFlow("Idle")
    val syncStatus: StateFlow<String> = _syncStatus

    private val _logs = MutableStateFlow<List<String>>(emptyList())
    val logs: StateFlow<List<String>> = _logs

    fun startSync() {
        viewModelScope.launch {
            _syncStatus.value = "Syncing..."
            addLog("Starting JGit Sync...")
            
            try {
                // Placeholder for real logic - would normally use JGit to pull/push
                addLog("Checking local repository...")
                _syncStatus.value = "Success"
                addLog("Sync completed successfully.")
            } catch (e: Exception) {
                _syncStatus.value = "Error"
                addLog("Sync failed: ${e.message}")
            }
        }
    }

    private fun addLog(message: String) {
        _logs.value = _logs.value + message
    }
}
