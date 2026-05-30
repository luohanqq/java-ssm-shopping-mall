package util;

import org.junit.Test;

import static org.junit.Assert.*;

public class MD5UtilTest {

    @Test
    public void testMd5WithNormalString() {
        // 已知 "hello" 的 MD5 值
        String result = MD5Util.md5("hello");
        assertEquals("5d41402abc4b2a76b9719d911017c592", result);
    }

    @Test
    public void testMd5WithEmptyString() {
        // 空字符串的 MD5 值是固定的
        String result = MD5Util.md5("");
        assertEquals("d41d8cd98f00b204e9800998ecf8427e", result);
    }

    @Test
    public void testMd5WithChineseText() {
        // 中文文本的 MD5 值应该一致
        String result = MD5Util.md5("你好世界");
        assertNotNull(result);
        assertEquals(32, result.length());
        // 再次调用验证结果一致
        assertEquals(result, MD5Util.md5("你好世界"));
    }

    @Test
    public void testMd5WithPassword() {
        // 模拟密码加密场景
        String password = "123456";
        String hashed = MD5Util.md5(password);
        assertNotNull(hashed);
        assertEquals(32, hashed.length());
        // 加密结果不等于原密码
        assertNotEquals(password, hashed);
    }

    @Test
    public void testMd5Consistency() {
        // 同样的输入应该产生同样的输出
        String input = "test_password_abc";
        String first = MD5Util.md5(input);
        String second = MD5Util.md5(input);
        assertEquals(first, second);
    }

    @Test
    public void testMd5DifferentInputs() {
        // 不同输入应该产生不同的输出
        String hash1 = MD5Util.md5("password1");
        String hash2 = MD5Util.md5("password2");
        assertNotEquals(hash1, hash2);
    }

    @Test
    public void testMd5OutputLength() {
        // MD5 输出固定为 32 位十六进制字符串
        String result = MD5Util.md5("any_string");
        assertEquals(32, result.length());
    }

    @Test
    public void testMd5WithSpecialCharacters() {
        String result = MD5Util.md5("!@#$%^&*()");
        assertNotNull(result);
        assertEquals(32, result.length());
    }

    @Test
    public void testMd5WithLongString() {
        // 测试较长字符串
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 1000; i++) {
            sb.append("a");
        }
        String result = MD5Util.md5(sb.toString());
        assertNotNull(result);
        assertEquals(32, result.length());
    }

    @Test
    public void testMd5WithWhitespace() {
        // 带空格的字符串
        String result1 = MD5Util.md5("hello world");
        String result2 = MD5Util.md5("helloworld");
        assertNotEquals(result1, result2);
    }

    @Test
    public void testMd5CaseSensitive() {
        // MD5 对大小写敏感
        String lower = MD5Util.md5("abc");
        String upper = MD5Util.md5("ABC");
        assertNotEquals(lower, upper);
    }

    @Test
    public void testMd5WithNumbers() {
        String result = MD5Util.md5("1234567890");
        assertEquals("e807f1fcf82d132f9bb018ca6738a19f", result);
    }

    @Test
    public void testMd5IsLowercase() {
        // 输出应该全部是小写
        String result = MD5Util.md5("Test");
        assertEquals(result, result.toLowerCase());
    }

    @Test
    public void testMd5WithNullInput() {
        // null 输入应该抛出异常
        try {
            MD5Util.md5(null);
            fail("应该抛出异常");
        } catch (Exception e) {
            // 预期行为：抛出 RuntimeException 或 NullPointerException
            assertTrue(e instanceof RuntimeException || e instanceof NullPointerException);
        }
    }
}
