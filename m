Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3F0606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IKO89jBY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rc92SspH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lAsIhF66M+ea1gQtifpSJFOo2lQQezVqyUiP7Q6WmB8=; b=IKO89jBYzLOJzU15Z1ZNKDORa/
	Ju8W/vY3gOHaFZ6hxTwhb+4GA7nrG3QXqGzIPvaRtHSZsYJ8nUnD0NVkNbBCGSaIfL0bCgfRV7Bbv
	ol/nzMczdyT77UqkvnH4hnUBsRr6N3qcrnrJ7qCzgG5usp1/LoEWcSFuANUpK4yPzpZ05EvTzB9db
	OhWZI9vRDge+ol2MDs+cDoIsY9/gYdzbNiAAsTlo4fVnzn576T6seSqPVilrxef/3p1I/7glwu+VG
	AC0OCtMOXg/QXrcloeAQVVt03GP2nQQ0P5ouFW/zF/+GetYBRxGn+rgmkv4WGUOZ09sIWikR5Cv5e
	Vq5MskKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf5b-00000004GHp-0TXN;
	Sun, 13 Dec 2026 08:37:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2F-00000004BID-0wm4;
	Sun, 13 Dec 2026 08:34:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6AE44051B;
	Sun, 13 Dec 2026 08:34:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150862;
	b=ZJJLrcMkFAvwLfzdOJ1k9cOMZoOZA/VEl5b3plgyD9B0+Gu1wg0aZWtiy8zg+pd4ymYC
	 4dG6naBrB3/OhRCV6D8EMzaMuKnUKKTx5qCmav9/Y2evV194lNrZtG2XFstqX5oj8jhMg
	 pygmRefNhbRdPaCAT4eiAUAvT1ZuNKWaj/9C2zlFfFeqFZkS53xMWAbVVJzLjZEfhzUPG
	 BXU1Mhj/55brqn5GPaz7Hx49Onmu6HaXx0C0QmrAGMIUOX3MyZ9vi7gmTDzYurRKhTg14
	 qpOGURHY88VKhMIsR5ERM6VBQvc54a/cBHRqsyAi9m0RVmGFzR0fOl0da8ULRhgT6Kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150862;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lAsIhF66M+ea1gQtifpSJFOo2lQQezVqyUiP7Q6WmB8=;
	b=Cflu+TaqMryKyEcdVki+xeb28roKT0tph182yKDaAUVgpMoK7Axh8+VpV+IXxAgDR5aE
	 z860NUwf34zM8I5y46GkdmyM5WaCefva9mkc1qhnPXg3YlsOrX97mKy2BVbPaSl0Iirhu
	 qLDdwpi4Er/ptLlfedk0/IWTUen77z5WE/rT1FhYbXgP+5rHmOccar3VZ9jCJHfZWMfLT
	 j6f4MqgMhkPaVPIDs1lV0fpe6Nb+e0EB3G1y8056i19YeuEJ5TAhT7iaBtDqaYqaN+iv4
	 tOIwaH9/IhAekR/m4wip/yHy2uNl4U+F+kw2F+v/RrSmdrCdMMCE5ow6jhBo5h/0RrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 410EF1F01563;
	Sun, 13 Dec 2026 08:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150862;
	bh=lAsIhF66M+ea1gQtifpSJFOo2lQQezVqyUiP7Q6WmB8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rc92SspH+0XiHEu4vA6u3/hqRnh/vTCEKIQ998UfOwwb++FfCx8hXjOo5U9YdrXRE
	 3edIYlTqdGM9xn3vC+pZj8pYaF2n+3mm4l+Xt/qL5nbwHtqgwvDQR4LDztMBw/9qd/
	 O34rhW3iXMYGUmbQD3C22sVu2JMxQiTEB7pVUcq4ClubikUZyQeciRa4RBo4Z002oC
	 SnEn0bKkdHsR7MefNyHRxVJPLGN1XqYrXBNh1cHLSO1jrgIlZweiBE+m8DwrcSdeS3
	 aR6TJrWkAugXOHFeWS+wnjAAq5KXPZA6l0SPRToBiYwLBuYVLAY6k6bra7eag88XK+
	 tSQ5pLnmpk11A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2DF753357;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:21 +0530
Subject: [PATCH 3/3] Input: mtk-pmic-keys - Add MT6363
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-keys-v1-3-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
In-Reply-To: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chen Zhong <chen.zhong@mediatek.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150858; l=2711;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=3JToCrNhfU7y8Uqz4e95JVke784i86SBmuf369Hdx9E=;
 b=dkzRBa6DHVaM6/8IPpG0Iz1TjSPh6LlHRRTfw4wkjZEL0amppAz/zvDalsRq9ui+tJ5vOU4jL
 xzureQL6xnBD8FfZVh+fM1GCbQTX2SBSqFuObbcRe5KICLBLkO8FTTY
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the keys of the MT6363 SPMI PMIC. Its parent is a plain regmap
device rather than an MT6397 MFD. The long press reset is configured by
the bootloader and left alone.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/input/keyboard/mtk-pmic-keys.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
index 401e7143185e..a2541851cb19 100644
--- a/drivers/input/keyboard/mtk-pmic-keys.c
+++ b/drivers/input/keyboard/mtk-pmic-keys.c
@@ -56,6 +56,7 @@ struct mtk_pmic_regs {
 	u32 pmic_rst_reg;
 	u32 rst_lprst_mask; /* Long-press reset timeout bitmask */
 	bool key_release_irq;
+	bool parent_regmap; /* the parent is a plain regmap device, not an MT6397 MFD */
 };
 
 static const struct mtk_pmic_regs mt6397_regs = {
@@ -134,6 +135,23 @@ static const struct mtk_pmic_regs mt6359_regs = {
 	.key_release_irq = true,
 };
 
+/*
+ * MT6363 (SPMI): long-press reset is configured by the bootloader in
+ * STRUP_CON11/12 and left alone (pmic_rst_reg = 0).
+ */
+#define MT6363_TOPSTATUS		0x1e
+
+static const struct mtk_pmic_regs mt6363_regs = {
+	.keys_regs[MTK_PMIC_PWRKEY_INDEX] =
+		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
+				   0x2, 0, 0, 0),
+	.keys_regs[MTK_PMIC_HOMEKEY_INDEX] =
+		MTK_PMIC_KEYS_REGS(MT6363_TOPSTATUS,
+				   0x8, 0, 0, 0),
+	.key_release_irq = true,
+	.parent_regmap = true,
+};
+
 struct mtk_pmic_keys_info {
 	struct mtk_pmic_keys *keys;
 	const struct mtk_pmic_keys_regs *regs;
@@ -164,6 +182,9 @@ static void mtk_pmic_keys_lp_reset_setup(struct mtk_pmic_keys *keys,
 	u32 value, mask;
 	int error;
 
+	if (!regs->pmic_rst_reg)
+		return;
+
 	kregs_home = &regs->keys_regs[MTK_PMIC_HOMEKEY_INDEX];
 	kregs_pwr = &regs->keys_regs[MTK_PMIC_PWRKEY_INDEX];
 
@@ -306,6 +327,9 @@ static DEFINE_SIMPLE_DEV_PM_OPS(mtk_pmic_keys_pm_ops, mtk_pmic_keys_suspend,
 
 static const struct of_device_id of_mtk_pmic_keys_match_tbl[] = {
 	{
+		.compatible = "mediatek,mt6363-keys",
+		.data = &mt6363_regs,
+	}, {
 		.compatible = "mediatek,mt6397-keys",
 		.data = &mt6397_regs,
 	}, {
@@ -348,8 +372,13 @@ static int mtk_pmic_keys_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	keys->dev = &pdev->dev;
-	keys->regmap = pmic_chip->regmap;
 	mtk_pmic_regs = of_id->data;
+	if (mtk_pmic_regs->parent_regmap)
+		keys->regmap = dev_get_regmap(pdev->dev.parent, NULL);
+	else
+		keys->regmap = pmic_chip->regmap;
+	if (!keys->regmap)
+		return -ENODEV;
 
 	keys->input_dev = input_dev = devm_input_allocate_device(keys->dev);
 	if (!input_dev) {

-- 
2.56.1



