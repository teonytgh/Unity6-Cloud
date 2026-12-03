using System;
using System.IO;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEditor.SceneManagement;
using UnityEngine;

public static class CloudSmoke
{
    private const string ScenePath = "Assets/CloudSmoke.unity";

    [MenuItem("Cloud Smoke/Create 3D Scene")]
    public static void CreateScene()
    {
        var scene = EditorSceneManager.NewScene(NewSceneSetup.DefaultGameObjects, NewSceneMode.Single);
        var cube = GameObject.CreatePrimitive(PrimitiveType.Cube);
        cube.name = "Unity Cloud Smoke Cube";
        cube.transform.rotation = Quaternion.Euler(20, 25, 0);

        var camera = Camera.main;
        camera.transform.position = new Vector3(3, 2, -5);
        camera.transform.LookAt(cube.transform.position);

        if (!EditorSceneManager.SaveScene(scene, ScenePath))
            throw new InvalidOperationException("Could not save the smoke scene.");
    }

    [MenuItem("Cloud Smoke/Build Android APK")]
    public static void BuildAndroid()
    {
        CreateScene();
        PlayerSettings.SetApplicationIdentifier(NamedBuildTarget.Android, "io.github.unity6cloud.smoke");
        PlayerSettings.Android.useCustomKeystore = false;
        EditorUserBuildSettings.buildAppBundle = false;

        string output = ReadOption("-customBuildPath") ?? "Build/Android/Unity6Cloud.apk";
        Directory.CreateDirectory(Path.GetDirectoryName(Path.GetFullPath(output)));
        var report = BuildPipeline.BuildPlayer(
            new[] { ScenePath }, output, BuildTarget.Android, BuildOptions.Development);
        if (report.summary.result != BuildResult.Succeeded || !File.Exists(output))
            throw new InvalidOperationException($"Android build failed: {report.summary.result}");
        Debug.Log($"Android APK created at {Path.GetFullPath(output)}");
    }

    private static string ReadOption(string name)
    {
        var args = Environment.GetCommandLineArgs();
        int index = Array.IndexOf(args, name);
        return index >= 0 && index + 1 < args.Length ? args[index + 1] : null;
    }
}
