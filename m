Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD20B606A690
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 19:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dIy0B2R7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L41k3Rxi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f9TtUJ5qrwvk8Acp7U7CTG0DyywUNp2f8piXpAbGxMI=; b=dIy0B2R7ZmXB8y7oP0giMunXyi
	uaic/LO6V67AelQZt9ia0b+CqaiRWybtt53qxcMc5C6KdDvrv/Ej8dkBlSwxoBc4PE/q63TM2HAJS
	ZHLh6BO2XWa6Vwrpa4JNSuYp78QCATi9G+wkSJkoP9Ix1ShM/G8JEV3dhKrNnc5HSc9RGTBdreLHX
	zzsFqVxz+wNU1VeBGnzICqT2U9JEvdcAP0xVDBf8Wj5DFWKMmFLye7ON1Ni8H16d+ACE5LpbQ7Ef4
	sQe+EQUsUZY645ToTObgBumXXrynLCCmwhjzKv/7UVdQ+VBPT6rfRZvXBgTGsfDXN7o7hXlLyRqmo
	uuInTG2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYplm-0000000Cbok-1Kuh;
	Wed, 02 Dec 2026 19:13:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpli-0000000CbkQ-3QUy;
	Wed, 02 Dec 2026 19:13:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5397143D1C;
	Wed,  2 Dec 2026 19:13:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796238809;
	b=NtNq5cKIhwDOp+NkspVmJ4XDbWpG4HFZj+dNdxCsSuTtzE9MlMJyyumsTitNEy1Tcpmy
	 9f/OSUbOOGBrCU5Etrc87zCf7kG6R3IZZyThbv1vNY50wziqs3YU6vAF0PWwsS7NvSI3g
	 ydv1MjgGTBEfBhrFQeqNZTTG8Bifc6Nv+OG9oxIcUgHRVquMbibge6oWcWu+MpSdhfN4n
	 Anc4d6YIq9QuK1Mh2GfA10ifMtd/qiKWc55eG8+Qa27MGYK51QsqTAjEotKnTqHHFVaZf
	 +PydYiFukQYNC+wNIaCrQZc6zOwfK/ZCbvZs212KMDo6pZsUFQy03P+rR4s76W2Mlzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796238809;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=f9TtUJ5qrwvk8Acp7U7CTG0DyywUNp2f8piXpAbGxMI=;
	b=rL9zkNOmVWGkTRHDY7r08XAFVmPql3+8DXWR06pzlYOIUZ2JAKxdO/Y7KaUmHjufh9Yg
	 Pt2I51FZRCk55QdWjzSZThlG5CEWE5iu4D/5TRuydqY9I8GY10MWBza3JHbgbE9Y/I7YF
	 j5z9V9ourZr/QnqvdIBRkng04o5bBe8s7NoLnSNqsi9Q2qfzMDs0I+F3j5eMyMzYq0SLi
	 h+cIyUOR/dmK8NmtZUaT1ZKeO8DjSm6NliSJKkmyuxDj9DFLZnNcuOIC18RTERF3OBcUq
	 1hEwp8z3xsKgcQwMSRelB0c1+Fde0fWfQlR+Wd4MJXCteNgQalA2EjG0uwy4g2WBDPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F3031F00897;
	Wed,  2 Dec 2026 19:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238809;
	bh=f9TtUJ5qrwvk8Acp7U7CTG0DyywUNp2f8piXpAbGxMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L41k3RxiUCzSNUk94yjVABSOmxAfurEtWNrlC/qUJsZcL5lIbE6OybstezFg5hAEy
	 bzW9h8X7XZ0n8ZcJxBVj8pkAzDLxJoFd7gHJNm5vANpNVo7OC+zKhTSi9quhnNoJJ/
	 Wug1XUzqEdzb+KcWX3V8tjA60SGO60HUYw4LwW8Xe68GdXQym0DIgO5Jja8qTvyJJ5
	 G5d0faY+IfnwKjfB/aWoPfmz7XUy2X74VqPoVn0ICnbUNJCaBU3UCs9eQ/Aol6y+1B
	 jl4dgmjuRtZZ19dmXMSdf6brGtGRHR4JjOTFx8n8qm8QuBuM1Ojk70mqw6kMIk2vaB
	 XtF0TlOwi4coA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD20B4F602;
	Wed,  2 Dec 2026 19:13:21 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Wed, 02 Dec 2026 19:13:08 +0000
Subject: [PATCH 2/2] mmc: mtk-sd: Add support for MT6797
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mt6797-msdc-support-v1-2-1e78263a95c2@protonmail.ch>
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
To: Chaotian Jing <chaotian.jing@mediatek.com>, 
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796238801; l=1484;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=OUjSXV90FcejQJSsvHAODCbufceKOJe11JuB4cSiX/4=;
 b=XAT/zZsbtUtRC8jR/xq/1a/xcT8203oA3yPT1imurbpG3mZjr6lzbwgGWFxpAVAP7nbgxa73d
 01Err02MCaSADJMqVaIVpJm189rEvQ2OGe9AsSpeukvdATTkRTifcBK
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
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
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

Add support for MT6797 with a new compatible string and data.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/mmc/host/mtk-sd.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index 20bebb20de2c..b7a45d56d897 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -580,6 +580,19 @@ static const struct mtk_mmc_compatible mt6795_compat = {
 	.support_64g = false,
 };
 
+static const struct mtk_mmc_compatible mt6797_compat = {
+	.clk_div_bits = 12,
+	.recheck_sdio_irq = true,
+	.hs400_tune = false,
+	.pad_tune_reg = MSDC_PAD_TUNE0,
+	.async_fifo = true,
+	.data_tune = true,
+	.busy_check = false,
+	.stop_clk_fix = false,
+	.enhance_rx = false,
+	.support_64g = true,
+};
+
 static const struct mtk_mmc_compatible mt7620_compat = {
 	.clk_div_bits = 8,
 	.recheck_sdio_irq = true,
@@ -718,6 +731,7 @@ static const struct of_device_id msdc_of_ids[] = {
 	{ .compatible = "mediatek,mt2712-mmc", .data = &mt2712_compat},
 	{ .compatible = "mediatek,mt6779-mmc", .data = &mt6779_compat},
 	{ .compatible = "mediatek,mt6795-mmc", .data = &mt6795_compat},
+	{ .compatible = "mediatek,mt6797-mmc", .data = &mt6797_compat},
 	{ .compatible = "mediatek,mt7620-mmc", .data = &mt7620_compat},
 	{ .compatible = "mediatek,mt7622-mmc", .data = &mt7622_compat},
 	{ .compatible = "mediatek,mt7986-mmc", .data = &mt7986_compat},

-- 
2.56.0



