-- CreateEnum
CREATE TYPE "Type" AS ENUM ('gym', 'calisthenic', 'running');

-- CreateEnum
CREATE TYPE "SetType" AS ENUM ('warmup', 'normal', 'dropset', 'failure', 'assisted', 'interval_work', 'interval_rest');

-- CreateEnum
CREATE TYPE "WorkoutType" AS ENUM ('strength', 'hypertrophy', 'endurance', 'easy', 'tempo', 'interval', 'recovery', 'long');

-- CreateTable
CREATE TABLE "User" (
    "id" SERIAL NOT NULL,
    "firstName" TEXT NOT NULL,
    "lastName" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "profilePict" TEXT,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Exercise" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "muscle" TEXT NOT NULL,
    "type" "Type" NOT NULL,

    CONSTRAINT "Exercise_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Activity" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER NOT NULL,
    "date" TIMESTAMPTZ NOT NULL,
    "notes" TEXT,
    "duration" INTEGER,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Activity_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityExercise" (
    "id" SERIAL NOT NULL,
    "activityId" INTEGER NOT NULL,
    "exerciseId" INTEGER NOT NULL,
    "workoutType" "WorkoutType",
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ActivityExercise_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityExerciseSets" (
    "id" SERIAL NOT NULL,
    "activityExerciseId" INTEGER NOT NULL,
    "setNumber" INTEGER NOT NULL,
    "setType" "SetType" NOT NULL DEFAULT 'normal',
    "reps" INTEGER,
    "weight" DOUBLE PRECISION,
    "duration" INTEGER,
    "distance" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ActivityExerciseSets_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WorkoutPlan" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "WorkoutPlan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PlanExercise" (
    "id" SERIAL NOT NULL,
    "planId" INTEGER NOT NULL,
    "exerciseId" INTEGER NOT NULL,
    "order" INTEGER NOT NULL,

    CONSTRAINT "PlanExercise_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PlanExerciseSet" (
    "id" SERIAL NOT NULL,
    "planExerciseId" INTEGER NOT NULL,
    "setNumber" INTEGER NOT NULL,
    "reps" INTEGER,
    "weight" DOUBLE PRECISION,
    "duration" INTEGER,
    "distance" DOUBLE PRECISION,

    CONSTRAINT "PlanExerciseSet_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE INDEX "Activity_userId_date_idx" ON "Activity"("userId", "date");

-- CreateIndex
CREATE INDEX "ActivityExercise_activityId_idx" ON "ActivityExercise"("activityId");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityExercise_activityId_exerciseId_key" ON "ActivityExercise"("activityId", "exerciseId");

-- CreateIndex
CREATE INDEX "ActivityExerciseSets_activityExerciseId_idx" ON "ActivityExerciseSets"("activityExerciseId");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityExerciseSets_activityExerciseId_setNumber_key" ON "ActivityExerciseSets"("activityExerciseId", "setNumber");

-- CreateIndex
CREATE INDEX "WorkoutPlan_userId_idx" ON "WorkoutPlan"("userId");

-- CreateIndex
CREATE UNIQUE INDEX "PlanExercise_planId_order_key" ON "PlanExercise"("planId", "order");

-- CreateIndex
CREATE UNIQUE INDEX "PlanExercise_planId_exerciseId_key" ON "PlanExercise"("planId", "exerciseId");

-- CreateIndex
CREATE UNIQUE INDEX "PlanExerciseSet_planExerciseId_setNumber_key" ON "PlanExerciseSet"("planExerciseId", "setNumber");

-- AddForeignKey
ALTER TABLE "Activity" ADD CONSTRAINT "Activity_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActivityExercise" ADD CONSTRAINT "ActivityExercise_activityId_fkey" FOREIGN KEY ("activityId") REFERENCES "Activity"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActivityExercise" ADD CONSTRAINT "ActivityExercise_exerciseId_fkey" FOREIGN KEY ("exerciseId") REFERENCES "Exercise"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActivityExerciseSets" ADD CONSTRAINT "ActivityExerciseSets_activityExerciseId_fkey" FOREIGN KEY ("activityExerciseId") REFERENCES "ActivityExercise"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WorkoutPlan" ADD CONSTRAINT "WorkoutPlan_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PlanExercise" ADD CONSTRAINT "PlanExercise_planId_fkey" FOREIGN KEY ("planId") REFERENCES "WorkoutPlan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PlanExercise" ADD CONSTRAINT "PlanExercise_exerciseId_fkey" FOREIGN KEY ("exerciseId") REFERENCES "Exercise"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PlanExerciseSet" ADD CONSTRAINT "PlanExerciseSet_planExerciseId_fkey" FOREIGN KEY ("planExerciseId") REFERENCES "PlanExercise"("id") ON DELETE CASCADE ON UPDATE CASCADE;
