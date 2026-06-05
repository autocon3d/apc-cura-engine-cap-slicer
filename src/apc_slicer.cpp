
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <format>

#include "Application.h"
#include "communication/CommandLine.h"

extern "C" {
    int64_t cura_engine_slice(const char* settings_json) {
        std::cout << std::format("[SPACEPATH:LOG] cura_engine_slice call with json: {}\n", settings_json);

        std::vector<std::string> arguments;
        arguments.emplace_back("CuraEngine");
        arguments.emplace_back("slice");
        arguments.emplace_back("-j");
        arguments.emplace_back(settings_json);

        std::vector<char*> argv;
        for (const auto& arg : arguments) {
            argv.push_back((char*)arg.data());
        }
        argv.push_back(nullptr);

        try {
            cura::Application::getInstance().run(argv.size() - 1, argv.data());
        } catch (const std::exception& e) {
            std::cout << std::format("[SPACEPATH:LOG] Exception in cura_engine_slice: {}\n", e.what());
            return -1;
        } catch (...) {
            std::cout << std::format("[SPACEPATH:LOG] Unknown exception in cura_engine_slice\n");
            return -1;
        }

        return 0;
    }
}
