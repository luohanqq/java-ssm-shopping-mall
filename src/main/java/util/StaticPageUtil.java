package util;

import freemarker.template.Configuration;
import freemarker.template.Template;
import freemarker.template.TemplateException;

import java.io.*;
import java.util.Map;

public class StaticPageUtil {

    private static final Configuration cfg = new Configuration(Configuration.VERSION_2_3_32);

    static {
        try {
            cfg.setClassLoaderForTemplateLoading(
                    StaticPageUtil.class.getClassLoader(),
                    "templates"
            );
            cfg.setDefaultEncoding("UTF-8");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * 生成静态 HTML
     * @param templateName ftl 模板名
     * @param data 数据模型
     * @param outFile 输出文件路径
     */
    public static void generate(String templateName,
                                Map<String, Object> data,
                                String outFile)
            throws IOException, TemplateException {

        Template template = cfg.getTemplate(templateName);
        File file = new File(outFile);
        File parent = file.getParentFile();
        if (!parent.exists()) parent.mkdirs();

        try (Writer writer = new OutputStreamWriter(
                new FileOutputStream(file), "UTF-8")) {
            template.process(data, writer);
        }
    }
}
