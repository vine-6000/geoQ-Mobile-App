import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_core/firebase_core.dart';

class DatabaseService {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

  String errMessage = '';

  // ===================== LISTEN =====================
  Stream<DatabaseEvent> listenToPath(String path) {
    errMessage = '';

    return _dbRef.child(path).onValue.handleError((error) {
      // Catch and categorize the error
      if (error is FirebaseException) {
        switch (error.code) {
          case 'permission-denied':
            errMessage = 'Access denied to this data.';
            break;
          default:
            errMessage = 'A database error occurred.';
        }
      } else {
        errMessage = 'An unexpected error occurred.';
      }
      // You can also print it to the console for debugging
      print("Stream Error: $error");
    });
  }

  // ===================== WRITE =====================
  Future<bool> writeData(String path, Map<String, dynamic> data) async {
    errMessage = '';
    try {
      final ref = _dbRef.child(path);
      await ref.set(data);
      return true;
    } on FirebaseException catch (e) {
      switch (e.code) {
        case 'permission-denied':
          errMessage = 'You do not have permission to perform this action.';
          break;
        case 'network-error':
          errMessage = 'No internet connection.';
          break;
        default:
          errMessage = 'Failed to save data. Please try again.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  // ===================== READ =====================
  Future<DataSnapshot?> readData(String path) async {
    errMessage = '';
    try {
      final ref = _dbRef.child(path);
      final snapshot = await ref.get();
      return snapshot.exists ? snapshot : null;
    } on FirebaseException catch (e) {
      switch (e.code) {
        case 'permission-denied':
          errMessage = 'You do not have permission to view this data.';
          break;
        case 'network-error':
          errMessage = 'No internet connection.';
          break;
        default:
          errMessage = 'Failed to load data.';
      }
      return null;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return null;
    }
  }

  // ===================== UPDATE =====================
  Future<bool> updateData({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    errMessage = '';
    try {
      final ref = _dbRef.child(path);
      await ref.update(data);
      return true;
    } on FirebaseException catch (e) {
      switch (e.code) {
        case 'permission-denied':
          errMessage = 'You are not allowed to update this data.';
          break;
        case 'network-error':
          errMessage = 'No internet connection.';
          break;
        default:
          errMessage = 'Failed to update data.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  // ===================== DELETE =====================
  Future<bool> deleteData(String path) async {
    errMessage = '';
    try {
      final ref = _dbRef.child(path);
      await ref.remove();
      return true;
    } on FirebaseException catch (e) {
      switch (e.code) {
        case 'permission-denied':
          errMessage = 'You are not allowed to delete this data.';
          break;
        case 'network-error':
          errMessage = 'No internet connection.';
          break;
        default:
          errMessage = 'Failed to delete data.';
      }
      return false;
    } catch (_) {
      errMessage = 'Something went wrong. Try again later.';
      return false;
    }
  }

  // ===================== STREAM (REAL-TIME) =====================
  Stream<DataSnapshot?> streamData(String path) {
    errMessage = '';

    final ref = _dbRef.child(path);

    return ref.onValue
        .map((event) {
          return event.snapshot.exists ? event.snapshot : null;
        })
        .handleError((error) {
          if (error is FirebaseException) {
            switch (error.code) {
              case 'permission-denied':
                errMessage = 'Access denied to this data.';
                break;
              default:
                errMessage = 'Real-time sync failed.';
            }
          } else {
            errMessage = 'Something went wrong with the data stream.';
          }
        })
        .asBroadcastStream();
  }

  Future<bool> writeAnyData(String path, dynamic value) async {
    errMessage = '';
    try {
      final ref = _dbRef.child(path);
      await ref.set(value); // value can be int, string, map, list
      return true;
    } on FirebaseException catch (e) {
      errMessage = 'Failed to save data: ${e.message}';
      return false;
    } catch (_) {
      errMessage = 'Something went wrong';
      return false;
    }
  }
}

class AppUser {
  final String email;
  final String displayName;
  final String role;

  AppUser({required this.email, required this.displayName, required this.role});

  factory AppUser.fromSnapshot(DataSnapshot snapshot) {
    final data = snapshot.value as Map<dynamic, dynamic>;
    return AppUser(
      email: data['email']?.toString() ?? '',
      displayName: data['displayName']?.toString() ?? '',
      role: data['role']?.toString() ?? '',
    );
  }
}

//how to use it

// final snapshot = await databaseService.readData('users/$uid');

// if (snapshot != null) {
//   final user = AppUser.fromSnapshot(snapshot);

//   print(user.email);
//   print(user.displayName);
//   print(user.role);
// }
