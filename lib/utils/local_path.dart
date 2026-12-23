final _drivePath = RegExp(r'^[A-Za-z]:[\\/]');

/// Whether [value] is a file on this device rather than an address: a path
/// from the root, or on Windows one that starts with a drive letter.
bool isLocalFilePath(String value) => value.startsWith('/') || _drivePath.hasMatch(value);
