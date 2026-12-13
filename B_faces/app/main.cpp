#include <opencv2/highgui.hpp>
#include <opencv2/imgcodecs.hpp>
#include <opencv2/imgproc.hpp>
#include <opencv2/objdetect.hpp>
#include <iostream>
#include <string>
#include <vector>
#ifdef _WIN32
#include <windows.h>
#endif

// Аргументы: картинка  каскад.xml  результат.jpg  [--no-window]
int main(int argc, char** argv) {
#ifdef _WIN32
    SetConsoleOutputCP(CP_UTF8);
#endif
    if (argc < 4) {
        std::cout << "Использование: face_detect картинка каскад.xml результат.jpg\n";
        return 1;
    }
    cv::Mat image = cv::imread(argv[1], cv::IMREAD_COLOR);
    if (image.empty()) {
        std::cout << "Не удалось открыть картинку: " << argv[1] << "\n";
        return 1;
    }
    cv::CascadeClassifier cascade;
    if (!cascade.load(argv[2])) {
        std::cout << "Не удалось загрузить каскад: " << argv[2] << "\n";
        return 1;
    }

    cv::Mat gray;
    cv::cvtColor(image, gray, cv::COLOR_BGR2GRAY);
    cv::equalizeHist(gray, gray);

    std::vector<cv::Rect> faces;
    cascade.detectMultiScale(gray, faces, 1.1, 3, 0, cv::Size(30, 30));
    std::cout << "Найдено лиц: " << faces.size() << "\n";

    cv::Mat result = image.clone();
    for (const cv::Rect& f : faces) {
        cv::Point center(f.x + f.width / 2, f.y + f.height / 2);
        cv::ellipse(result, center, cv::Size(f.width / 2, f.height / 2),
                    0, 0, 360, cv::Scalar(255, 0, 255), 4);
    }
    cv::imwrite(argv[3], result);

    if (argc < 5 || std::string(argv[4]) != "--no-window") {
        cv::imshow("Before", image);
        cv::imshow("After", result);
        std::cout << "Щёлкните по окну с картинкой и нажмите любую клавишу для выхода.\n";
        cv::waitKey(0);
    }
    return 0;
}
