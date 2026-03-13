using System.ComponentModel;
using CLRMd.MCP.Services;
using Microsoft.Diagnostics.Runtime;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class ThreadAnalysisTools
{
    [McpServerTool, Description("List all managed threads with ID, OS ID, state, exception presence, and kind.")]
    public static string ListThreads(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var threads = session.Runtime.Threads;

            var results = threads.Select(t => new
            {
                managedThreadId = t.ManagedThreadId,
                osThreadId = t.OSThreadId,
                address = Helpers.FormatAddress(t.Address),
                state = t.State.ToString(),
                isAlive = t.IsAlive,
                isFinalizer = t.IsFinalizer,
                isGC = t.IsGc,
                isBackground = t.State.HasFlag(ClrThreadState.TS_Background),
                isThreadPoolWorker = t.State.HasFlag(ClrThreadState.TS_TPWorkerThread),
                isCompletionPort = t.State.HasFlag(ClrThreadState.TS_CompletionPortThread),
                gcMode = t.GCMode.ToString(),
                lockCount = t.LockCount,
                hasException = t.CurrentException != null,
                exceptionType = t.CurrentException?.Type?.Name
            }).ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "list_threads",
                data = new { threads = results, totalCount = results.Count }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get the managed stack trace for a specific thread.")]
    public static string ThreadStack(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Managed thread ID or OS thread ID")] int threadId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var thread = FindThread(session.Runtime, threadId);
            if (thread == null)
                return Helpers.ErrorJson($"Thread with ID {threadId} not found.");

            var frames = new List<object>();
            int count = 0;
            ulong lastSp = 0;

            foreach (var frame in thread.EnumerateStackTrace())
            {
                if (++count > 1000) break;
                if (frame.StackPointer != 0 && frame.StackPointer == lastSp && count > 2) break;
                lastSp = frame.StackPointer;

                frames.Add(new
                {
                    kind = frame.Kind.ToString(),
                    methodSignature = frame.Method?.Signature ?? frame.FrameName ?? "<unknown>",
                    methodName = frame.Method?.Name,
                    typeName = frame.Method?.Type?.Name,
                    instructionPointer = Helpers.FormatAddress(frame.InstructionPointer),
                    stackPointer = Helpers.FormatAddress(frame.StackPointer),
                    ilOffset = frame.Method != null ? frame.Method.GetILOffset(frame.InstructionPointer) : -1,
                    compilationType = frame.Method?.CompilationType.ToString()
                });
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "thread_stack",
                data = new
                {
                    managedThreadId = thread.ManagedThreadId,
                    osThreadId = thread.OSThreadId,
                    frames,
                    frameCount = frames.Count
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get the exception on a specific thread, including inner exception chain and stack trace.")]
    public static string ThreadException(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Managed thread ID or OS thread ID")] int threadId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var thread = FindThread(session.Runtime, threadId);
            if (thread == null)
                return Helpers.ErrorJson($"Thread with ID {threadId} not found.");

            var exception = thread.CurrentException;
            if (exception == null)
                return Helpers.ToJson(new
                {
                    dumpId,
                    tool = "thread_exception",
                    data = new { hasException = false, message = "No exception on this thread." }
                });

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "thread_exception",
                data = new
                {
                    hasException = true,
                    exception = FormatException(exception)
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Get thread pool diagnostics including worker counts, completion ports, and CPU utilization.")]
    public static string ThreadpoolStats(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var tp = session.Runtime.ThreadPool;
            if (tp == null)
                return Helpers.ToJson(new
                {
                    dumpId,
                    tool = "threadpool_stats",
                    data = new { available = false, message = "Thread pool information not available." }
                });

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "threadpool_stats",
                data = new
                {
                    available = true,
                    usingPortableThreadPool = tp.UsingPortableThreadPool,
                    usingWindowsThreadPool = tp.UsingWindowsThreadPool,
                    cpuUtilization = tp.CpuUtilization,
                    minThreads = tp.MinThreads,
                    maxThreads = tp.MaxThreads,
                    activeWorkerThreads = tp.ActiveWorkerThreads,
                    idleWorkerThreads = tp.IdleWorkerThreads,
                    retiredWorkerThreads = tp.RetiredWorkerThreads,
                    totalCompletionPorts = tp.TotalCompletionPorts,
                    freeCompletionPorts = tp.FreeCompletionPorts,
                    maxCompletionPorts = tp.MaxCompletionPorts
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("Find all threads with active exceptions - quick exception finder.")]
    public static string ThreadsWithExceptions(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var threads = session.Runtime.Threads
                .Where(t => t.CurrentException != null)
                .Select(t => new
                {
                    managedThreadId = t.ManagedThreadId,
                    osThreadId = t.OSThreadId,
                    exceptionType = t.CurrentException!.Type?.Name ?? "<unknown>",
                    exceptionMessage = t.CurrentException.Message,
                    hResult = t.CurrentException.HResult,
                    hasInnerException = t.CurrentException.Inner != null
                })
                .ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "threads_with_exceptions",
                data = new { threads, count = threads.Count }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    private static ClrThread? FindThread(ClrRuntime runtime, int threadId)
    {
        return runtime.Threads.FirstOrDefault(t => t.ManagedThreadId == threadId)
            ?? runtime.Threads.FirstOrDefault(t => (int)t.OSThreadId == threadId);
    }

    private static object FormatException(ClrException exception)
    {
        var stackFrames = exception.StackTrace.Select(f => new
        {
            methodSignature = f.Method?.Signature ?? f.FrameName ?? "<unknown>",
            typeName = f.Method?.Type?.Name,
            instructionPointer = Helpers.FormatAddress(f.InstructionPointer)
        }).ToList();

        return new
        {
            type = exception.Type?.Name ?? "<unknown>",
            message = exception.Message,
            hResult = exception.HResult,
            address = Helpers.FormatAddress(exception.Address),
            stackTrace = stackFrames,
            innerException = exception.Inner != null ? FormatException(exception.Inner) : null
        };
    }
}
