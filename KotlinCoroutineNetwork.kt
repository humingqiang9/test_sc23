import kotlinx.coroutines.*
import kotlinx.coroutines.Dispatchers.IO
import kotlin.random.Random

// 协程网络请求示例
fun main() = runBlocking {
    val coroutineScope = CoroutineScope(Dispatchers.Default)
    
    // 发起网络请求
    val result = coroutineScope.async {
        fetchDataFromApi("https://jsonplaceholder.typicode.com/posts/1")
    }
    
    // 等待结果并保存
    val data = result.await()
    println("获取到的数据: $data")
    
    // 保存到文件
    saveDataToFile(data)
}

// 模拟网络请求函数
suspend fun fetchDataFromApi(url: String): String = withContext(IO) {
    // 模拟网络延迟
    delay(1000)
    
    // 这里可以使用真正的HTTP客户端如ktor或okhttp
    // val response = HttpClient().get(url)
    // return@withContext response.body()
    
    // 模拟返回数据
    "{\"id\":1,\"title\":\"Kotlin协程网络请求\",\"body\":\"使用协程进行异步网络请求\"}"
}

// 保存数据到文件
fun saveDataToFile(data: String) {
    val fileName = "data_${Random.nextInt()}.txt"
    val file = java.io.File(fileName)
    
    file.writeText(data)
    println("数据已保存到文件: $fileName")
}
