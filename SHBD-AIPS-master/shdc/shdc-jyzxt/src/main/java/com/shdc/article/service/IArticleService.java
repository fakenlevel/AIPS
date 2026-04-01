package com.shdc.article.service;

import java.util.List;
import com.shdc.article.domain.Article;

/**
 * 文章发布Service接口
 * 
 * @author ruoyi
 * @date 2025-05-25
 */
public interface IArticleService 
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
     * 批量删除文章发布
     * 
     * @param articleIds 需要删除的文章发布主键集合
     * @return 结果
     */
    public int deleteArticleByArticleIds(Long[] articleIds);

    /**
     * 删除文章发布信息
     * 
     * @param articleId 文章发布主键
     * @return 结果
     */
    public int deleteArticleByArticleId(Long articleId);
}
