import 'package:drift/drift.dart';

class Semesters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get startDate => text()(); // YYYY-MM-DD
  TextColumn get endDate => text()(); // YYYY-MM-DD
  IntColumn get defaultMinBps =>
      integer().withDefault(const Constant(7500))();
  IntColumn get workingDaysMask =>
      integer().withDefault(const Constant(31))(); // Mon..Fri
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class Subjects extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId =>
      integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  TextColumn get code => text()();
  TextColumn get name => text()();
  TextColumn get type => text().withDefault(const Constant('theory'))();
  TextColumn get faculty => text().withDefault(const Constant(''))();
  IntColumn get colorValue => integer().withDefault(const Constant(0xFF1E88E5))();
  IntColumn get minBpsOverride => integer().nullable()();
  IntColumn get sessionUnits => integer().withDefault(const Constant(1))();
  IntColumn get priorAttendedHalfUnits =>
      integer().withDefault(const Constant(0))();
  IntColumn get priorHeldHalfUnits =>
      integer().withDefault(const Constant(0))();
  RealColumn get credits => real().withDefault(const Constant(3.0))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

class TimetableSlots extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId =>
      integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  IntColumn get subjectId =>
      integer().references(Subjects, #id, onDelete: KeyAction.cascade)();
  IntColumn get dayOfWeek => integer()(); // 1=Mon .. 7=Sun
  IntColumn get startMinutes => integer()();
  IntColumn get endMinutes => integer()();
  TextColumn get room => text().withDefault(const Constant(''))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}

class Holidays extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId =>
      integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  TextColumn get date => text()(); // YYYY-MM-DD
  TextColumn get label => text()();
}

class LeaveLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId =>
      integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  TextColumn get leaveType => text().withDefault(const Constant('medical'))();
  TextColumn get startDate => text()(); // YYYY-MM-DD
  TextColumn get endDate => text()(); // YYYY-MM-DD
  TextColumn get reason => text().withDefault(const Constant(''))();
  TextColumn get attachmentPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class ClassSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId =>
      integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  TextColumn get date => text()(); // YYYY-MM-DD
  IntColumn get timetableSlotId => integer()
      .nullable()
      .references(TimetableSlots, #id, onDelete: KeyAction.setNull)();
  IntColumn get subjectId =>
      integer().references(Subjects, #id, onDelete: KeyAction.cascade)();
  IntColumn get originalSubjectId => integer()
      .nullable()
      .references(Subjects, #id, onDelete: KeyAction.setNull)();
  IntColumn get startMinutes => integer()();
  IntColumn get endMinutes => integer()();
  TextColumn get room => text().withDefault(const Constant(''))();
  IntColumn get unitsOverride => integer().nullable()();
  TextColumn get sessionKind =>
      text().withDefault(const Constant('regular'))();
  TextColumn get rescheduledFromDate => text().nullable()();
  IntColumn get rescheduledFromSlotId => integer().nullable()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  TextColumn get note => text().nullable()();
  IntColumn get leaveLogId => integer()
      .nullable()
      .references(LeaveLogs, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get markedAt => dateTime().nullable()();
}

class PlannerItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId =>
      integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  IntColumn get subjectId => integer()
      .nullable()
      .references(Subjects, #id, onDelete: KeyAction.setNull)();
  TextColumn get kind => text().withDefault(const Constant('assignment'))();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  DateTimeColumn get dueAt => dateTime()();
  DateTimeColumn get reminderAt => dateTime().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt => dateTime().nullable()();
}

class InternalMarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get subjectId =>
      integer().references(Subjects, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text()();
  RealColumn get obtainedMarks => real()();
  RealColumn get maxMarks => real()();
  RealColumn get weightPercent => real()();
  DateTimeColumn get recordedAt => dateTime().withDefault(currentDateAndTime)();
}

class GradeScales extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
}

class GradeScaleEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get scaleId =>
      integer().references(GradeScales, #id, onDelete: KeyAction.cascade)();
  TextColumn get letter => text()();
  RealColumn get minScore => real()();
  RealColumn get gradePoint => real()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

class PastSemesters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get credits => real()();
  RealColumn get sgpa => real()();
}

class SubjectGrades extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId =>
      integer().references(Semesters, #id, onDelete: KeyAction.cascade)();
  IntColumn get subjectId => integer()
      .nullable()
      .references(Subjects, #id, onDelete: KeyAction.setNull)();
  TextColumn get subjectName => text()();
  RealColumn get credits => real()();
  TextColumn get gradeLetter => text()();
  RealColumn get gradePoint => real()();
}

class AppSettingsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get activeSemesterId => integer().nullable()();
  TextColumn get latePolicy => text().withDefault(const Constant('present'))();
  TextColumn get dutyLeavePolicy =>
      text().withDefault(const Constant('present'))();
  TextColumn get medicalLeavePolicy =>
      text().withDefault(const Constant('excused'))();
  IntColumn get preClassReminderMinutes =>
      integer().withDefault(const Constant(10))();
  BoolColumn get postClassPromptEnabled =>
      boolean().withDefault(const Constant(true))();
  IntColumn get postClassDelayMinutes =>
      integer().withDefault(const Constant(2))();
  BoolColumn get eveningSummaryEnabled =>
      boolean().withDefault(const Constant(true))();
  IntColumn get eveningSummaryMinutes =>
      integer().withDefault(const Constant(1200))(); // 20:00
  BoolColumn get criticalAlertEnabled =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get lowHeadroomWarningEnabled =>
      boolean().withDefault(const Constant(true))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
}
