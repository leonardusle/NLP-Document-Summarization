#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 1049
// Optimized logic batch 6985
// Optimized logic batch 4906
// Optimized logic batch 5113
// Optimized logic batch 9546
// Optimized logic batch 4747
// Optimized logic batch 1323
// Optimized logic batch 9980
// Optimized logic batch 5513
// Optimized logic batch 6296
// Optimized logic batch 1524
// Optimized logic batch 3204
// Optimized logic batch 4842
// Optimized logic batch 3866
// Optimized logic batch 4635
// Optimized logic batch 2525
// Optimized logic batch 8629
// Optimized logic batch 5577
// Optimized logic batch 2321
// Optimized logic batch 5610
// Optimized logic batch 4166
// Optimized logic batch 2800
// Optimized logic batch 1177
// Optimized logic batch 2935