#' Play FAH Sound Effect
#'
#' This function plays the FAH Echo Sound Effect.
#' It uses 'afplay' on macOS, and attempts to use powershell on Windows.
#'
#' @export
play_fah <- function() {
  sound_path <- system.file("extdata", "fah.mp3", package = "fahsound")
  
  if (sound_path == "") {
    warning("Audio file 'fah.mp3' not found in package.")
    return(invisible(NULL))
  }

  sysname <- Sys.info()["sysname"]
  
  if (sysname == "Darwin") {
    # Mac
    system(paste0("afplay '", sound_path, "' &"))
  } else if (sysname == "Windows") {
    # Windows
    cmd <- paste0("powershell -c \"(New-Object Media.SoundPlayer '", sound_path, "').Play()\"")
    system(cmd, wait = FALSE, ignore.stdout = TRUE, ignore.stderr = TRUE)
  } else {
    # Linux (requires alsa-utils or similar)
    system(paste0("aplay '", sound_path, "' &"), ignore.stdout = TRUE, ignore.stderr = TRUE)
  }
  
  invisible(NULL)
}

#' Enable FAH Error Sound
#'
#' Sets the global R error option to play the FAH sound.
#'
#' @export
enable_fah <- function() {
  options(error = function() {
    play_fah()
  })
  # Note: message() might be cleaner, but we want to ensure it works
}

#' Disable FAH Error Sound
#'
#' Removes the error handler.
#'
#' @export
disable_fah <- function() {
  options(error = NULL)
}

.onLoad <- function(libname, pkgname) {
  enable_fah()
}
