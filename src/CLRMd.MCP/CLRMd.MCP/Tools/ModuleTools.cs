using System.ComponentModel;
using CLRMd.MCP.Services;
using ModelContextProtocol.Server;

namespace CLRMd.MCP.Tools;

[McpServerToolType]
public static class ModuleTools
{
    [McpServerTool, Description("List all loaded managed modules (assemblies/DLLs) with metadata.")]
    public static string ListModules(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var modules = session.Runtime.AppDomains
                .SelectMany(ad => ad.Modules)
                .DistinctBy(m => m.Address)
                .Select(m => new
                {
                    name = m.Name,
                    assemblyName = m.AssemblyName,
                    address = Helpers.FormatAddress(m.Address),
                    imageBase = Helpers.FormatAddress(m.ImageBase),
                    size = (long)m.Size,
                    isDynamic = m.IsDynamic,
                    isPEFile = m.IsPEFile,
                    layout = m.Layout.ToString(),
                    debuggingMode = m.DebuggingMode.ToString()
                })
                .ToList();

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "list_modules",
                data = new { modules, totalCount = modules.Count }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("List all AppDomains with name, ID, and module count.")]
    public static string ListAppdomains(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var runtime = session.Runtime;

            var appDomains = runtime.AppDomains.Select(ad => new
            {
                id = ad.Id,
                name = ad.Name,
                address = Helpers.FormatAddress(ad.Address),
                moduleCount = ad.Modules.Length,
                configFile = ad.ConfigurationFile,
                applicationBase = ad.ApplicationBase
            }).ToList();

            object? systemDomain = null;
            if (runtime.SystemDomain != null)
            {
                systemDomain = new
                {
                    name = runtime.SystemDomain.Name,
                    address = Helpers.FormatAddress(runtime.SystemDomain.Address),
                    moduleCount = runtime.SystemDomain.Modules.Length
                };
            }

            object? sharedDomain = null;
            if (runtime.SharedDomain != null)
            {
                sharedDomain = new
                {
                    name = runtime.SharedDomain.Name,
                    address = Helpers.FormatAddress(runtime.SharedDomain.Address),
                    moduleCount = runtime.SharedDomain.Modules.Length
                };
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "list_appdomains",
                data = new
                {
                    appDomains,
                    systemDomain,
                    sharedDomain,
                    totalCount = appDomains.Count
                }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }

    [McpServerTool, Description("List types defined in a specific module, optionally filtered by name.")]
    public static string ModuleTypes(
        DumpManager manager,
        [Description("Dump session ID")] string dumpId,
        [Description("Module name (substring match)")] string moduleName,
        [Description("Type name filter (substring, case-insensitive)")] string? nameFilter = null,
        [Description("Maximum results to return (default: 100)")] int maxResults = 100)
    {
        try
        {
            var session = manager.GetSession(dumpId);
            var module = session.Runtime.AppDomains
                .SelectMany(ad => ad.Modules)
                .FirstOrDefault(m => m.Name?.Contains(moduleName, StringComparison.OrdinalIgnoreCase) == true);

            if (module == null)
                return Helpers.ErrorJson($"No module matching '{moduleName}' found. Use list_modules to see loaded modules.");

            var types = new List<object>();
            var total = 0;

            foreach (var (methodTable, token) in module.EnumerateTypeDefToMethodTableMap())
            {
                var type = session.Heap.GetTypeByMethodTable(methodTable);
                if (type == null) continue;

                var name = type.Name;
                if (nameFilter != null && !(name?.Contains(nameFilter, StringComparison.OrdinalIgnoreCase) ?? false))
                    continue;

                total++;
                if (types.Count < maxResults)
                {
                    types.Add(new
                    {
                        typeName = name,
                        methodTable = Helpers.FormatAddress(methodTable),
                        metadataToken = token,
                        isValueType = type.IsValueType
                    });
                }
            }

            return Helpers.ToJson(new
            {
                dumpId,
                tool = "module_types",
                data = new
                {
                    moduleName = module.Name,
                    types
                },
                pagination = new { returned = types.Count, total, hasMore = total > maxResults }
            });
        }
        catch (Exception ex)
        {
            return Helpers.ErrorJson(ex.Message);
        }
    }
}
