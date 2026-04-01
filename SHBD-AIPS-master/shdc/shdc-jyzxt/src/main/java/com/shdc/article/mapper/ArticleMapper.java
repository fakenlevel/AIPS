package com.shdc.article.mapper;

import java.util.List;
import com.shdc.article.domain.Article;
import org.apache.ibatis.annotations.Mapper;

/**
 * 文章发布Mapper接口
 * 
 * @author ruoyi
 * @date 2025-05-25
 */
@Mapper
public interface ArticleMapper 
{
    /**
     * 查询文章发布
     * 
     * @param articleId 文章发布主键
     * @return 文章发布
     */
    public Article selectArticleByArticleId(Long articleId);

    /**
     * 查询文章发布列表
     * 
     * @param article 文章发布
     * @return 文章发布集合
     */
    public List<Article> selectArticleList(Article article);

    /**
     * 新增文章发布
     * 
     * @param article 文章发布
     * @return 结果
     */
    public int insertArticle(Article article);

    /**
     * 修改文章发布
     * 
     * @param article 文章发布
     * @return 结果
     */
    public int updateArticle(Article article);

    /**
     * 删除文章发布
     * 
     * @param articleId 文章发布主键
     * @return 结果
     */
    public int deleteArticleByArticleId(Long articleId);

    /**
     * 批量删除文章发布
     * 
     * @param articleIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteArticleByArticleIds(Long[] articleIds);
}
